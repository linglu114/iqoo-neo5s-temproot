#!/system/bin/sh
cp /data/local/tmp/daemon_patched.apk /data/adb/modules/zygisk_lsposed/daemon.apk
ls -l /data/adb/modules/zygisk_lsposed/daemon.apk
rm -rf /data/adb/lspd/lock
cd /data/adb/modules/zygisk_lsposed || exit 1
nohup ./daemon --force > /data/local/tmp/lspd_new.log 2>&1 &
sleep 30
echo '=== procs ==='
ps -A -o PID,NAME | grep -iE 'lspd|app_process' | head
echo '=== monitor socket ==='
ls -l /data/adb/lspd/monitor 2>&1
echo '=== log files ==='
ls -t /data/adb/lspd/log/ 2>/dev/null | head -3
echo '=== lspd_new.log ==='
tail -20 /data/local/tmp/lspd_new.log