#!/system/bin/sh
rm -rf /data/adb/lspd/config /data/adb/lspd/log /data/adb/lspd/log.old /data/adb/lspd/lock /data/adb/lspd/monitor /data/adb/lspd/zn_monitor /data/adb/lspd/.cli_sock 2>/dev/null
mkdir -p /data/adb/lspd
runcon u:r:system_server:s0 /system/bin/sh -c 'cd /data/adb/modules/zygisk_vector && nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/data/local/tmp/vec21.log 2>&1 &'
sleep 8
echo '=== ps ==='
ps -A -o PID,NAME 2>/dev/null | grep -E 'lspd|vectord'
echo '=== lspd dir ==='
ls -la /data/adb/lspd/ 2>/dev/null
echo '=== vec log ==='
cat /data/local/tmp/vec21.log 2>/dev/null | tail -12
echo '=== logcat ==='
logcat -d -t 300 2>/dev/null | grep -iE 'vector|LSPosed|bridge|VectorDaemon' | tail -30
echo DONE