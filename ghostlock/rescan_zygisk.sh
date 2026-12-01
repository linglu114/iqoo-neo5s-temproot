#!/system/bin/sh
echo "=== rescan zygisk modules ==="
/data/adb/modules/zygisksu/bin/zygiskd stop 2>&1
sleep 2
kill -9 $(pidof zygiskd64) 2>/dev/null
kill -9 $(pidof zn-daemon) 2>/dev/null
sleep 1
mv /data/adb/zygisksu/modules_info /data/adb/zygisksu/modules_info.old4 2>/dev/null
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn_rescan.log 2>&1 &
sleep 8
echo "--- modules_info ---"
cat /data/adb/zygisksu/modules_info 2>&1 | head -6
echo "--- status ---"
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | grep -E "modules|zygote_states|inject_state|root_status"
echo "=== soft reboot ==="
sync
kill -9 $(pidof system_server)
echo KILLED
