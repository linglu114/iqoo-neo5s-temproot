#!/system/bin/sh
echo "=== start zygiskd ==="
kill -9 $(pidof zygiskd64) 2>/dev/null
sleep 1
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn_start.log 2>&1 &
sleep 8
echo "zygiskd_pid=$(pidof zygiskd64)"
echo "--- modules_info ---"
cat /data/adb/zygisksu/modules_info 2>&1 | head -6
echo "--- status ---"
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | head -12
echo "--- start Vector daemon if missing ---"
if [ -z "$(pidof lspd)" ]; then
  rm -f /data/adb/lspd/lock
  runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/data/local/tmp/vecprod2.log 2>&1 &'
  sleep 10
fi
echo "lspd_pid=$(pidof lspd)"
echo "=== soft reboot ==="
sync
kill -9 $(pidof system_server)
echo "KILLED"
