#!/usr/bin/env bash
# deploy/03-stage-b.sh —— 段 B：等 injector 落盘，然后只读判定（不碰设备状态）。
#
# injector 在段 A 结束时就已 setsid 脱离，时序是：
#   +0s   开始等
#   +60s  检查 nsdaemon
#   +60s  起 lspd（注册 serial，顶掉 system_server，触发二次重启）
#   +70..160s  每 2s 查 system_server maps，直到 zygisk_vector/zygisk 出现 >= 3 段
#   之后  用 root 跑 chk3.sh 写 /data/local/tmp/inject_result.txt
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

WAIT_MAX="${WAIT_MAX:-240}"

need_device

hr
say "段 B：等 injector 写 inject_result.txt（最多 ${WAIT_MAX}s）"
waited=0
found=0
while [ "$waited" -lt "$WAIT_MAX" ]; do
  sz=$(ash "stat -c %s $DEV_TMP/inject_result.txt 2>/dev/null" | tr -d '\r')
  if [ -n "${sz:-}" ] && [ "${sz:-0}" -gt 0 ]; then
    found=1
    say "已落盘：$DEV_TMP/inject_result.txt（$sz B，等待 ${waited}s）"
    break
  fi
  sleep 5
  waited=$((waited+5))
  [ $((waited % 30)) -eq 0 ] && say "  t=${waited}s 还没写（injector 仍在等 nsdaemon / 注入中）"
done

if [ "$found" -eq 0 ]; then
  hr
  say "injector 日志尾部（判断它卡在哪一步）"
  ash "tail -30 $DEV_TMP/injector.out 2>/dev/null" | tr -d '\r' | sed 's/^/  /'
  ash "tail -20 $DEV_TMP/post_prod2.out 2>/dev/null" | tr -d '\r' | sed 's/^/  /'
  die "等不到 inject_result.txt。若 injector.out 里有 ABORT: nsdaemon 不在 ⇒ 重跑段 A（需先重启）。"
fi

hr
say "自检结果（chk3.sh）"
dump=$(ash "cat $DEV_TMP/inject_result.txt 2>/dev/null" | tr -d '\r')
printf '%s\n' "$dump" | sed 's/^/  /'

# 解析判据（只认 maps 计数：zygisk 模块 so 段数）
get() { printf '%s\n' "$dump" | sed -n "s/.*$1=\([0-9][0-9]*\).*/\1/p" | head -1; }
ENF=$(printf '%s\n' "$dump" | sed -n 's/.*enforce=\([A-Za-z]*\).*/\1/p' | head -1)
SS_SO=$(get ss_so);        SS_SO=${SS_SO:-0}
SS_LIBZ=$(get ss_libz);    SS_LIBZ=${SS_LIBZ:-0}
ZY_SO=$(get zy_so);        ZY_SO=${ZY_SO:-0}
ZY_LIBZ=$(get zy_libz);    ZY_LIBZ=${ZY_LIBZ:-0}
KSU=$(get kernelsu);       KSU=${KSU:-0}

hr
say "判定"
echo "  kernelsu=$KSU  enforce=$ENF   zygote64: so=$ZY_SO libz=$ZY_LIBZ   system_server: so=$SS_SO libz=$SS_LIBZ"
if [ "$ENF" != "Enforcing" ]; then
  warn "❌ SELinux 不是 Enforcing（当前 $ENF）⇒ injector 的 [5] 恢复步骤没生效"
  warn "   处理：adb shell su -c 'setenforce 1' 后重跑本脚本（只读判据）"
  exit 1
fi
if [ "$SS_SO" -ge 3 ] && [ "$SS_LIBZ" -ge 3 ]; then
  say "✅ 成功：zygisk 已注入 zygote，Vector 已注入 system_server"
  say "   去管理器确认：Vector「已激活 2.1 (3073) · API 101」"
  exit 0
fi
if [ "$ZY_SO" -lt 3 ]; then
  warn "❌ zygote64 里没有 zygisk_vector/zygisk ⇒ zygiskd 没起来或没连上"
  warn "   处理：整机重启后重跑段 A（一次开机一枪）"
elif [ "$SS_SO" -lt 3 ]; then
  warn "❌ zygote 有 zygisk，但 system_server 没有 ⇒ lspd 没抢到 serial / 二次重启没发生"
  warn "   处理：再跑一次段 A 的注入阶段（bash deploy/02-stage-a.sh 会重打靶，需重启）；"
  warn "   或手工：adb shell su -c 'kill -9 $(pidof system_server)' 后重跑本脚本"
fi
exit 1
