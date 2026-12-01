#!/system/bin/sh
# deploy/dev/daemon-start.sh —— 起 zygiskd（setsid 脱离进程组）
# 为什么必须 setsid：non-setsid 的 daemon 与调用者同进程组，
# system_server 崩溃 / zygote 重启时 libprocessgroup 的清理会把它一起带走。
set -u
echo "=== daemon-start $(date) ==="
pkill -9 zn-daemon 2>/dev/null
pkill -9 zygiskd 2>/dev/null
pkill -9 zn-nsdaemon 2>/dev/null
sleep 1
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisksu && exec sh ./post-fs-data.sh' > /data/local/tmp/zn_a.log 2>&1 < /dev/null &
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
