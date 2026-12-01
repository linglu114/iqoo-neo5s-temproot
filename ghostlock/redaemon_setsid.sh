#!/system/bin/sh
exec 2>&1
echo "=== redaemon setsid $(date) ==="
pkill -9 zn-daemon 2>/dev/null; pkill -9 zygiskd 2>/dev/null; pkill -9 zn-nsdaemon 2>/dev/null
sleep 1
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisksu && exec sh ./post-fs-data.sh' > /data/local/tmp/zn_b.log 2>&1 < /dev/null &
echo "launched=$!"
sleep 12
echo "--- procs"
ps -A | grep -E 'zn-|zygiskd'
echo "--- files"
ls -l /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info 2>&1
echo "--- log"
cat /data/local/tmp/zn_b.log
echo "=== done $(date) ==="
