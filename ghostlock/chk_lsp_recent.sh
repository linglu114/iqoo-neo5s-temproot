#!/system/bin/sh
echo '=== recent LSPosed lines (last 200 matching) ==='
logcat -d 2>/dev/null | grep -E 'LSPosed' | tail -45
echo '=== monitor socket ==='
ls -l /data/adb/lspd/monitor 2>&1
echo DONE