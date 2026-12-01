#!/system/bin/sh
echo "enforce_before=$(getenforce)"
setenforce 0 2>&1
echo "enforce_after=$(getenforce)"
for p in /proc/[0-9]*; do pid=${p#/proc/}; c=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null); case "$c" in *lspd*) kill -9 $pid;; esac; done
rm -f /data/adb/lspd/lock
rm -rf /data/adb/lspd/log
nohup unshare -m sh -c '/data/adb/modules/zygisk_lsposed/daemon --system-server-max-retry=3' > /data/local/tmp/lsp111c.log 2>&1 &
sleep 10
echo '--- proc ---'
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo '--- lspd dir ---'
ls -l /data/adb/lspd/ | head
echo '--- logcat ---'
logcat -d -t 200 2>/dev/null | grep -iE 'LSPosed|lspd' | tail -12
echo DONE