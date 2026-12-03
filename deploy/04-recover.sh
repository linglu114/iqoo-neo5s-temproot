#!/usr/bin/env bash
# deploy/04-recover.sh —— 不重新打靶，恢复 Vector 注入
#
# 适用场景：KSU 还在（/proc/modules 有 kernelsu），但 Vector 失效
#   - ss_so=0 / zy_so=0（maps 里没有 zygisk_vector/zygisk）
#   - zn-daemon / zn-nsdaemon / lspd 都没了
# 典型成因：system_server 崩溃 -> zygote 重启 -> processgroup 清理连带杀掉 daemon
#
# 不做的事：不打靶、不加载内核模块、不写 /data/adb/modules。
set -u
. "$(dirname "$0")/lib.sh"

need_device

KSU=$(ash "grep -c kernelsu /proc/modules 2>/dev/null" | tr -d '\r')
if [ "${KSU:-0}" -lt 1 ]; then
  die "本 boot 没有 kernelsu —— 还没提权，先跑 02-stage-a.sh"
fi

say "投放设备端脚本"
a push "$(winpath "$DEPLOY_DIR/dev/daemon-start.sh")" "$DEV_TMP/daemon-start.sh" >/dev/null || die "push daemon-start.sh 失败"
a push "$(winpath "$DEPLOY_DIR/dev/recover.sh")"      "$DEV_TMP/recover.sh"      >/dev/null || die "push recover.sh 失败"
a push "$(winpath "$ASSET_DIR/injector.sh")"          "$DEV_TMP/injector.sh"    >/dev/null || die "push injector.sh 失败"
a push "$(winpath "$ASSET_DIR/vector_daemon_nomount.sh")" "$DEV_TMP/vector_daemon_nomount.sh" >/dev/null || die "push vector_daemon_nomount.sh 失败"

say "起 zygiskd（setsid）"
asu "sh $DEV_TMP/daemon-start.sh" || die "daemon 起不来（先看 /data/local/tmp/zn_a.log）"

say "起 injector + kill zygote（adb 会掉 20–60s）"
asu "sh $DEV_TMP/recover.sh" || warn "recover.sh 退出码非 0，继续等 injector 落盘"
wait_adb 180 || die "adb 没回来"

say "等 injector 落盘（最长 240s）"
i=0
SZ=""
while [ "$i" -lt 240 ]; do
  SZ=$(ash "stat -c %s $DEV_TMP/inject_result.txt 2>/dev/null" | tr -d '\r')
  [ -n "${SZ:-}" ] && [ "${SZ:-0}" -gt 0 ] && break
  i=$((i+5)); sleep 5
done

if [ -z "${SZ:-}" ] || [ "${SZ:-0}" -eq 0 ]; then
  warn "inject_result.txt 没出现，看 $DEV_TMP/injector.out"
  ash "tail -30 $DEV_TMP/injector.out" || true
  exit 1
fi

say "自检结果"
ash "cat $DEV_TMP/inject_result.txt"

SO=$(ash "sed -n 's/.*ss_so=\([0-9]*\).*/\1/p' $DEV_TMP/inject_result.txt" | tr -d '\r' | tail -1)
LZ=$(ash "sed -n 's/.*ss_libz=\([0-9]*\).*/\1/p' $DEV_TMP/inject_result.txt" | tr -d '\r' | tail -1)
ENF=$(ash "sed -n 's/.*enforce=\([A-Za-z]*\).*/\1/p' $DEV_TMP/inject_result.txt" | tr -d '\r' | tail -1)
SO=${SO:-0}; LZ=${LZ:-0}; ENF=${ENF:-unknown}
hr
if [ "$SO" -ge 3 ] && [ "$LZ" -ge 3 ] && [ "$ENF" = "Enforcing" ]; then
  say "恢复成功：system_server 已加载 zygisk_vector so（ss_so=$SO ss_libz=$LZ enforce=$ENF）"
  say "打开 Vector 管理器确认显示「已激活 2.1 (3073)」"
else
  warn "恢复失败：enforce=$ENF ss_so=$SO ss_libz=$LZ（期望 Enforcing 且 ss_so/ss_libz >=3）"
  [ "$ENF" != "Enforcing" ] && warn "   处理：adb shell su -c 'setenforce 1' 后重跑本脚本（只读判据）"
  warn "再跑一次本脚本；连续两次失败建议整机重启后重跑 02-stage-a.sh"
  exit 1
fi
