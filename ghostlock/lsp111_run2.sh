#!/system/bin/sh
echo '=== kill lspd ==='
for p in /proc/[0-9]*; do pid=${p#/proc/}; c=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null); case "$c" in *lspd*) echo kill $pid; kill -9 $pid;; esac; done
sleep 1
echo '=== wipe lspd state ==='
rm -rf /data/adb/lspd/config /data/adb/lspd/config_backup /data/adb/lspd/log /data/adb/lspd/log.old /data/adb/lspd/lock /data/adb/lspd/monitor
ls /data/adb/lspd/
echo '=== start daemon ==='
nohup unshare -m sh -c '/data/adb/modules/zygisk_lsposed/daemon --system-server-max-retry=3' > /data/local/tmp/lsp111b.log 2>&1 &
sleep 10
echo '--- proc ---'
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo '--- lspd dir ---'
ls -l /data/adb/lspd/ 2>/dev/null
echo '--- logcat ---'
logcat -d -t 200 2>/dev/null | grep -iE 'LSPosed|lspd' | tail -15
echo DONE