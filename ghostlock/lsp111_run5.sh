#!/system/bin/sh
for p in /proc/[0-9]*; do pid=${p#/proc/}; c=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null); case "$c" in *lspd*) kill -9 $pid;; esac; done
sleep 1
rm -f /data/adb/lspd/lock
rm -rf /data/adb/lspd/log
rm -f /data/local/tmp/lsp111e.log
runcon u:r:system_server:s0 /system/bin/sh -c 'cd /data/adb/modules/zygisk_lsposed && nohup unshare -m ./daemon --system-server-max-retry=3 > /data/local/tmp/lsp111e.log 2>&1 &'
sleep 15
echo '--- proc ---'
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo '--- logcat last ---'
logcat -d 2>/dev/null | grep -E 'LSPosed' | tail -20
echo '--- monitor ---'
ls -l /data/adb/lspd/ 2>/dev/null
echo DONE