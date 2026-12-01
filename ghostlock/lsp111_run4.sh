#!/system/bin/sh
for p in /proc/[0-9]*; do pid=${p#/proc/}; c=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null); case "$c" in *lspd*) kill -9 $pid;; esac; done
sleep 1
rm -f /data/adb/lspd/lock
rm -rf /data/adb/lspd/log
rm -f /data/local/tmp/lsp111d.log
runcon u:r:system_server:s0 /system/bin/sh -c 'nohup unshare -m /data/adb/modules/zygisk_lsposed/daemon --system-server-max-retry=3 > /data/local/tmp/lsp111d.log 2>&1 &'
sleep 12
echo '--- proc ---'
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -iE 'lspd|vectord'
echo '--- log ---'
tail -20 /data/local/tmp/lsp111d.log 2>/dev/null
echo '--- lspd dir ---'
ls -l /data/adb/lspd/ 2>/dev/null | head
echo '--- logcat ---'
logcat -d 2>/dev/null | grep -E 'LSPosedService|LSPosed |lspd ' | tail -12
echo DONE