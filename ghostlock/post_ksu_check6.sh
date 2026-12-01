#!/system/bin/sh
echo "=== POST v58 start ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
getenforce
echo "--- absmod (allow_shell=1) ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko "allow_shell=1" > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
tail -3 /data/local/absmod_probe.out
echo "--- modules ---"
cat /proc/modules | grep -i kernel
echo "--- install ksud ---"
mkdir -p /data/adb
cp /data/local/tmp/ksud /data/adb/ksud
chmod 755 /data/adb/ksud
ls -l /data/adb/ksud
echo "--- kstest ---"
/data/local/tmp/kstest > /data/local/kstest.out 2>&1
echo "kstest rc=$?"
cat /data/local/kstest.out
echo "--- dmesg ksu ---"
dmesg 2>&1 | grep -iE "kernelsu|ksu" | tail -25
chmod 644 /data/local/kstest.out /data/local/absmod_probe.out 2>/dev/null
chmod 755 /data/adb/ksud
echo "=== POST DONE ==="
sync
echo "--- manager check ---"
dmesg 2>&1 | grep -iE "manager|throne|uid" | tail -15
cat /proc/modules | grep -c kernelsu
