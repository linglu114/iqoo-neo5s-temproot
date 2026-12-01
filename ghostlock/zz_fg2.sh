#!/system/bin/sh
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
echo '=== run lspd fg ==='
timeout 25 ./lspd 2>&1 | head -40
echo "RC=$?"
echo '=== logcat tail for app_process ==='
logcat -d -t 300 2>/dev/null | grep -iE 'lspd|lsposed|app_process|FATAL|artd' | tail -20