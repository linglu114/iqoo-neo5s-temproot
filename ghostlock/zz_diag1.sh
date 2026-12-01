#!/system/bin/sh
echo '=== znctl status ==='
/data/adb/modules/zygisksu/bin/zygiskd status 2>/dev/null | head -40
echo '=== lspd log latest ==='
L=$(ls -t /data/adb/lspd/log/*.log 2>/dev/null | head -1); echo "file=$L"
[ -n "$L" ] && tail -40 "$L"
echo '=== logcat vector/zygisk ==='
logcat -d -t 800 2>/dev/null | grep -iE 'vector|zygisk|lspd|lsposed' | tail -40
echo '=== procs ==='
ps -A -o PID,NAME | grep -iE 'lspd|vectord|zygisk|xygote' | head -20