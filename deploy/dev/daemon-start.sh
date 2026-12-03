#!/system/bin/sh
# deploy/dev/daemon-start.sh —— 起 zygiskd（setsid 脱离进程组）
# 为什么必须 setsid：non-setsid 的 daemon 与调用者同进程组，
# system_server 崩溃 / zygote 重启时 libprocessgroup 的清理会把它一起带走。
# ★ Enforcing 同步：本脚本由 su 启动（ksu 域，rules54 里 ksu 被标 permissive），直接继承该域；
#   旧版无条件 runcon system_server，Enforcing 下读不了 /data/adb 且 accept 被拒。
set -u
echo "=== daemon-start $(date) ==="
echo "ctx=$(cat /proc/self/attr/current 2>/dev/null) enforce=$(getenforce 2>/dev/null)"
pkill -9 zn-daemon 2>/dev/null
pkill -9 zygiskd 2>/dev/null
pkill -9 zn-nsdaemon 2>/dev/null
sleep 1
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
rm -f /data/adb/modules/zygisksu/disable /data/adb/zygisksu/.abort_msg
[ -d /data/adb/modules/hma_oss_zygisk ] && touch /data/adb/modules/hma_oss_zygisk/disable
if su -c true >/dev/null 2>&1; then
  echo "zn_via=ksu_domain"
  setsid /system/bin/sh -c 'cd /data/adb/modules/zygisksu && exec sh ./post-fs-data.sh' > /data/local/tmp/zn_a.log 2>&1 < /dev/null &
else
  echo "zn_via=runcon_system_server"
  runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisksu && exec sh ./post-fs-data.sh' > /data/local/tmp/zn_a.log 2>&1 < /dev/null &
fi
i=0
while [ $i -lt 30 ]; do
  i=$((i+1))
  if [ -f /data/adb/zygisksu/modules_info ] && [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ]; then
    echo "daemon_ready=${i}s"
    exit 0
  fi
  sleep 1
done
echo "daemon_fail"
cat /data/local/tmp/zn_a.log 2>/dev/null
exit 1
