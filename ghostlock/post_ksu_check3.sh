#!/system/bin/sh
echo "=== POST v56 start ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
getenforce
echo "--- baseline kstest ---"
/data/local/tmp/kstest 2>&1 | head -3
echo "--- absmod ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko "allow_shell=1" > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
tail -3 /data/local/absmod_probe.out
echo "--- getenforce ---"
getenforce
echo "--- modules ---"
cat /proc/modules | grep -i kernel
echo "--- dmesg after absmod ---"
dmesg 2>&1 | grep -iE "kernelsu|ksu|direct:" | tail -25
echo "--- kstest after ---"
/data/local/tmp/kstest > /data/local/kstest.out 2>&1
echo "kstest rc=$?"
cat /data/local/kstest.out
echo "--- su test (copy of kstest named su) ---"
cp /data/local/tmp/kstest /data/local/tmp/su
chmod 755 /data/local/tmp/su
/data/local/tmp/su > /data/local/su.out 2>&1
echo "su rc=$?"
cat /data/local/su.out
echo "--- dmesg tail ---"
dmesg 2>&1 | tail -12
chmod 644 /data/local/kstest.out /data/local/su.out /data/local/ksu_probe.txt /data/local/absmod_probe.out 2>/dev/null
echo "=== POST DONE ==="
sync
