#!/system/bin/sh
echo "=== POST v62 start ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
getenforce
echo "--- uname BEFORE fix ---"
uname -s
echo "--- fixuts ---"
/data/local/tmp/absmod /data/local/tmp/fixuts_dev.ko > /data/local/fixuts.out 2>&1
echo "fixuts rc=$?"
cat /data/local/fixuts.out
echo "--- uname AFTER fix ---"
uname -s
echo "--- absmod kernelsu (allow_shell=1) ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko allow_shell=1 > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
tail -3 /data/local/absmod_probe.out
echo "--- modules ---"
cat /proc/modules | grep -iE "kernelsu|fixuts"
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
dmesg 2>&1 | grep -iE "kernelsu|ksu|seccomp|fixuts" | tail -25
chmod 644 /data/local/kstest.out /data/local/absmod_probe.out /data/local/fixuts.out 2>/dev/null
sync
echo "=== POST DONE ==="
cat /proc/modules | grep -c kernelsu
