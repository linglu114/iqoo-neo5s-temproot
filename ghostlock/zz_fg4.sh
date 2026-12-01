#!/system/bin/sh
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
logcat -c 2>/dev/null
nohup ./lspd > /data/local/tmp/lspd_fg4.log 2>&1 &
sleep 8
echo '=== logcat ==='
logcat -d 2>/dev/null | grep -iE 'lspd|LSPosed|AndroidRuntime|art |FATAL' | head -30
echo '=== out ==='
cat /data/local/tmp/lspd_fg4.log
echo '=== procs ==='
ps -A -o PID,NAME | grep -i lspd