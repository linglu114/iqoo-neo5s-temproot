#!/system/bin/sh
cp /data/local/tmp/daemon_out.apk /data/adb/modules/zygisk_lsposed/daemon.apk
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
echo '=== run lspd fg ==='
timeout 30 ./lspd 2>&1 | head -40
echo RC=$?
echo '=== monitor ==='
ls -l /data/adb/lspd/monitor 2>&1
echo '=== procs ==='
ps -A -o PID,NAME | grep -iE 'lspd' | head