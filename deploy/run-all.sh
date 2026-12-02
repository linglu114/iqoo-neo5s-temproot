#!/usr/bin/env bash
# deploy/run-all.sh —— 一条命令跑完：预检 → 装管理器 → 投放 → 段 A（打靶+KSU+模块）→ 注入 → 段 B（自检）
#
# 用法：
#   bash deploy/run-all.sh                  # 默认最多重试 3 次
#   bash deploy/run-all.sh --retry=1         # 只试 1 次
#   bash deploy/run-all.sh --reboot          # 先重启一次（确保干净 boot）
#   bash deploy/run-all.sh --fresh           # 先清掉 /data/adb 下的模块（真·全新，需当前有 root）
#   bash deploy/run-all.sh --no-probe        # 跳过 00-probe
#   bash deploy/run-all.sh --no-managers     # 跳过 05-managers（不装两个管理器 APK）
#
# 固化边界（重要）：
#   * 一次开机只能打一枪。若本 boot 已经打过（/proc/modules 有 kernelsu），脚本会自动重启后再打，
#     避免同 boot 二次打靶把设备打挂（rtmutex 的 punch 只对首次有效）。
#   * 打靶本身有约 1/3 概率失败（SLA 认不出自己的 task_struct ⇒ 安全闸不开火），属漏洞利用的性质，
#     脚本会自动 reboot 重试，每次重试约 2 分半。
#   * 真卡死（pr.log 停在 "即将 punch" 且 USB 整条掉线）无法自动恢复，脚本会在等不到设备时停下并提示
#     长按电源 10 秒强制重启。
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

RETRY=3
FORCE_REBOOT=0
FRESH=0
SKIP_PROBE="${SKIP_PROBE:-0}"
MANAGERS=1

for arg in "$@"; do
  case "$arg" in
    --retry=*)   RETRY="${arg#*=}" ;;
    --reboot)    FORCE_REBOOT=1 ;;
    --fresh)     FRESH=1 ;;
    --no-probe)  SKIP_PROBE=1 ;;
    --no-managers) MANAGERS=0 ;;
    -h|--help)   sed -n '2,18p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *)           die "未知参数: $arg（--help 看用法）" ;;
  esac
done

RUN_TS="$(date '+%Y%m%d-%H%M%S')"
RUN_DIR="$WORK_DIR/run_$RUN_TS"
mkdir -p "$RUN_DIR"

# tee_ <file>：从 stdin 抄一份到屏幕和文件（本机没有 tee 命令）
tee_() {
  local f="$1" l
  while IFS= read -r l; do
    printf '%s\n' "$l"
    printf '%s\n' "$l" >> "$f"
  done
}

# run_step <名字> <脚本路径> [参数...]：实时输出 + 落盘，返回脚本本身的退出码
run_step() {
  local name="$1"; shift
  local log="$RUN_DIR/$name.log"
  if bash "$@" 2>&1 | tee_ "$log"; then return 0; else return 1; fi
}

# dev_boot_id：设备当前 boot_id（读不到返回空）
dev_boot_id() { ash "cat /proc/sys/kernel/random/boot_id 2>/dev/null" 2>/dev/null | tr -d '\r'; }

# reboot_and_wait：重启并等 boot_completed=1；等不到就判定真卡死并退出 2
reboot_and_wait() {
  say "重启设备…"
  a reboot >/dev/null 2>&1
  sleep 8
  local t=0
  while [ "$t" -lt 180 ]; do
    if a get-state >/dev/null 2>&1; then
      local bc
      bc=$(ash getprop sys.boot_completed 2>/dev/null | tr -d '\r')
      if [ "$bc" = "1" ]; then
        say "boot 完成（等了 ${t}s，boot_id=$(dev_boot_id)）"
        sleep 8
        return 0
      fi
    fi
    sleep 5; t=$((t+5))
    [ $((t % 60)) -eq 0 ] && warn "等设备起来中（${t}s）"
  done
  hr
  warn "重启后 180s 设备没回来 —— 大概率是真卡死（USB 整条掉线）"
  warn "请长按电源键 10 秒强制重启，然后重跑本脚本"
  hr
  exit 2
}

# preflight：内核版本 / perf_event_paranoid / 资产齐全
preflight() {
  hr
  say "预检"
  local k
  k=$(ash "uname -r" | tr -d '\r')
  say "kernel=$k"
  case "$k" in
    5.4.281-qgki-g00caa393cdd5) : ;;
    *) warn "内核不是 5.4.281-qgki-g00caa393cdd5 —— ctrl.txt 的符号地址只对这个内核成立"
       die "内核不匹配，已停止" ;;
  esac
  local pep
  pep=$(ash "cat /proc/sys/kernel/perf_event_paranoid 2>/dev/null" | tr -d '\r')
  say "perf_event_paranoid=${pep:-?}"
  [ "$pep" = "-1" ] || warn "perf_event_paranoid 不是 -1，perfips 可能采集不到足够样本"
  say "资产齐全（$ASSET_DIR）"
  say "boot_id=$(dev_boot_id)"
  say "kernelsu=$(dev_count kernelsu /proc/modules)"
  say "日志目录：$RUN_DIR"
}

hr
say "iQOO Neo5S 临时 root + KernelSU + Vector —— 全流程"
say "硬约束：只利用漏洞，不刷写任何分区；临时 root 重启即失效"
say "参数：retry=$RETRY reboot=$FORCE_REBOOT fresh=$FRESH managers=$MANAGERS"
hr

# 资产检查放在设备检查之前：没插手机也能先告诉你缺哪几个资产
check_assets || die "资产不全 —— 先跑 bash deploy/00-fetch-assets.sh（NEO5S_ASSET_SRC=<本地目录> 或 ASSET_URL_BASE=<下载前缀>）"

need_device

if [ "$SKIP_PROBE" != "1" ]; then
  bash "$DEPLOY_DIR/00-probe.sh" > "$RUN_DIR/00-probe.log" 2>&1 || true
  say "00-probe 输出已存 $RUN_DIR/00-probe.log"
fi

preflight

# ---- fresh：清掉 /data/adb 下的模块（必须在本 boot 还有 root 时做，且要在闸门之前）----
if [ "$FRESH" = "1" ]; then
  if [ "$(dev_count kernelsu /proc/modules)" -gt 0 ]; then
    say "--fresh：清掉 /data/adb 下的模块与 ksud"
    asu "rm -rf /data/adb/modules /data/adb/modules_update /data/adb/ksud /data/adb/ksu /data/adb/lspd /data/adb/zygisksu /data/adb/metamodule /data/adb/service.d /data/adb/post-fs-data.d" >/dev/null 2>&1
    ash "rm -rf $DEV_TMP/*" >/dev/null 2>&1
    say "已清空；重启后从零开始"
    reboot_and_wait
  else
    warn "--fresh 需要当前有 root（kernelsu 未加载）；跳过清理，按已有模块继续"
  fi
fi

# ---- boot 闸门：本 boot 已打靶则先重启 ----
if [ "$(dev_count kernelsu /proc/modules)" -gt 0 ]; then
  warn "本 boot 已经打过一枪（/proc/modules 有 kernelsu）"
  warn "同 boot 二次打靶会卡死（punch 只对首次有效），自动重启后重来"
  reboot_and_wait
elif [ "$FORCE_REBOOT" = "1" ]; then
  say "--reboot 指定先重启"
  reboot_and_wait
fi

# ---- 管理器 APK（一次装好即可，重试循环里不重复跑；失败不阻塞 root/注入）----
if [ "$MANAGERS" = "1" ]; then
  hr
  say "步骤 0/4：安装管理器（KernelSU-Next / Vector）"
  if ! run_step 05-managers "$DEPLOY_DIR/05-managers.sh"; then
    warn "管理器未全部装好 —— 不影响 root 与 Vector 注入，流程继续"
    warn "稍后可单独重跑：bash deploy/05-managers.sh"
  fi
  wait_adb 60 || true
fi

# ---- 重试循环 ----
attempt=1
while [ "$attempt" -le "$RETRY" ]; do
  hr
  say "第 $attempt/$RETRY 次尝试（$(date '+%H:%M:%S')）"
  hr

  say "步骤 1/4：投放资产"
  if ! run_step 01-setup "$DEPLOY_DIR/01-setup.sh"; then
    warn "投放失败"; break
  fi
  wait_adb 120 || die "投放后 adb 掉了"

  hr
  say "步骤 2/4：段 A（打靶 → KSU → 模块 → zygiskd → injector → kill zygote）"
  if ! run_step 02-stage-a "$DEPLOY_DIR/02-stage-a.sh"; then
    warn "段 A 失败（第 $attempt 次）"
    if ! a get-state >/dev/null 2>&1; then
      warn "adb 也不在了，无法自动重试"
      hr
      warn "请长按电源键 10 秒强制重启，然后重跑：bash $0 --retry=$RETRY"
      hr
      exit 2
    fi
    if [ "$attempt" -eq "$RETRY" ]; then break; fi
    reboot_and_wait
    attempt=$((attempt+1))
    continue
  fi

  hr
  say "等 adb 从软重启里恢复"
  wait_adb 180 || warn "adb 还没回来，继续试段 B（它自己会重试）"

  hr
  say "步骤 3/4：段 B（等 injector 落盘 → 判据）"
  if run_step 03-stage-b "$DEPLOY_DIR/03-stage-b.sh"; then
    hr
    say "🎉 全流程成功：临时 root + KernelSU + Vector 已就绪（第 $attempt 次尝试）"
    say "   管理器：$(dev_version com.rifsxd.ksunext) / $(dev_version org.matrix.vector.manager)"
    say "   KernelSU-Next「工作中 · LKM (GKI1) · v3.4.2」；Vector「已激活 2.1 (3073)」"
    say "   日志：$RUN_DIR"
    hr
    exit 0
  fi

  warn "段 B 判定失败（第 $attempt 次）"
  if [ "$attempt" -eq "$RETRY" ]; then break; fi
  reboot_and_wait
  attempt=$((attempt+1))
done

hr
warn "重试 $RETRY 次仍未成功 —— 看 $RUN_DIR 下的日志"
warn "  02-stage-a.log：打靶与段 A 明细"
warn "  03-stage-b.log：注入判据"
warn "  常见：SLA 安全闸不开火（重跑即可）；zn_procs=0 看 .abort_msg；ss_so=0 看 injector.out"
hr
exit 1
