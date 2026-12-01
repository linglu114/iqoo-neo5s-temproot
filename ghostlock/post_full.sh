#!/system/bin/sh
echo "=== POST FULL start ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
getenforce
echo "--- uname BEFORE ---"
uname -s
/data/local/tmp/absmod /data/local/tmp/fixuts_dev.ko > /data/local/fixuts.out 2>&1
echo "fixuts rc=$?"
cat /data/local/fixuts.out
echo "--- uname AFTER ---"
uname -s
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko allow_shell=1 > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
tail -3 /data/local/absmod_probe.out
echo "--- modules ---"
cat /proc/modules | grep -iE "kernelsu|fixuts"
mkdir -p /data/adb
cp /data/local/tmp/ksud /data/adb/ksud
chmod 755 /data/adb/ksud
echo "--- start Vector daemon ---"
kill -9 $(pidof lspd) 2>/dev/null
sleep 1
rm -f /data/adb/lspd/lock
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/data/local/tmp/vecfull.log 2>&1 &'
sleep 10
echo "lspd_pid=$(pidof lspd)"
ls -l /data/adb/lspd/monitor 2>&1
echo "--- dex2oat wrapper ---"
grep -c dex2oat /proc/mounts
echo "--- soft reboot ---"
sync
kill -9 $(pidof system_server)
echo "KILLED_SYSTEM_SERVER"
sleep 3
echo "=== POST FULL DONE ==="
