#!/system/bin/sh
cd /data/adb/modules/zygisk_lsposed || exit 1
echo '=== run lspctl --help ==='
./lspctl --help 2>&1 | head -20
echo "RC=$?"
echo '=== procs ==='
ps -A -o PID,NAME | grep -iE 'lspctl|lspd' | head