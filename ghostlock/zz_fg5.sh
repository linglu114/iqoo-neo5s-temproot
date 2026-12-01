#!/system/bin/sh
cp /data/local/tmp/daemon_aligned.apk /data/adb/modules/zygisk_lsposed/daemon.apk
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
logcat -c 2>/dev/null
nohup ./lspd > /data/local/tmp/lspd_fg5.log 2>&1 &
sleep 15
echo '=== procs ==='
ps -A -o PID,NAME | grep -iE 'lspd' | head
echo '=== monitor ==='
ls -l /data/adb/lspd/monitor 2>&1
echo '=== logcat ==='
logcat -d 2>/dev/null | grep -iE 'lspd|LSPosed|AndroidRuntime|artd' | head -25
echo '=== out ==='
cat /data/local/tmp/lspd_fg5.log