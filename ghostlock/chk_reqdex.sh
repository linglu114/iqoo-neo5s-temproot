#!/system/bin/sh
echo '=== LSPosedService exception full ==='
logcat -d 2>/dev/null | grep -E 'LSPosedService' | grep -A30 'Uncaught exception' | head -40
echo '=== module dir ==='
ls -lR /data/adb/modules/zygisk_lsposed/ 2>/dev/null | head -40
echo '=== lspd dir ==='
ls -la /data/adb/lspd/ 2>/dev/null
echo '=== lspd running? ==='
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo DONE