#!/system/bin/sh
echo '=== zygisk status ==='
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | head -20
echo '=== start lspd ==='
rm -rf /data/adb/lspd/lock 2>/dev/null
cd /data/adb/modules/zygisk_lsposed || exit 1
nohup ./daemon --force > /data/local/tmp/lspd_out.log 2>&1 &
sleep 25
echo '=== procs ==='
ps -A -o PID,NAME | grep -iE 'lspd|zygisk|lsposed' | head
echo '=== daemon log ==='
ls -t /data/adb/lspd/log/*.log 2>/dev/null | head -2
L=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1); echo "file=$L"
[ -n "$L" ] && head -60 "$L"
echo '=== lspd_out ==='
tail -20 /data/local/tmp/lspd_out.log