#!/system/bin/sh
echo '=== logcat exists? ==='
logcat -d -t 5 2>&1 | head -5
echo '=== znctl ==='
su -c '/data/adb/modules/zygisksu/bin/zygiskd status 2>/dev/null | head -16' 2>/dev/null || /data/adb/modules/zygisksu/bin/zygiskd status 2>/dev/null | head -16
echo '=== system_server maps zygisk ==='
grep -ic zygisk /proc/26227/maps 2>/dev/null; echo rc=$?
echo '=== modules_info ==='
cat /data/adb/zygisksu/modules_info 2>/dev/null
echo DONE