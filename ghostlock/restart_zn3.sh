#!/system/bin/sh
pkill -9 -f "bin/zygiskd"
pkill -9 -f "zn-daemon"
sleep 1
cd /data/adb/modules/zygisksu || exit 1
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh ./post-fs-data.sh > /data/local/tmp/zn_start2.log 2>&1 &
sleep 5
echo "--- daemon ---"
ps -AZ | grep -E "zn-daemon|zygiskd"
echo "--- sockets ---"
cat /proc/net/unix | grep zn_
echo "--- magic ---"
cat /data/adb/zygisksu/.magic; echo
echo "--- status ---"
/data/adb/ksu/bin/znctl status 2>&1 | grep -E "zygote_states|inject_state"
