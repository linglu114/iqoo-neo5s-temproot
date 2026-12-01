#!/system/bin/sh
echo "=== POST ksu check start ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
chmod 644 /data/local/ksu_probe.txt 2>/dev/null
echo "--- getenforce before ---"
getenforce
echo "--- baseline kstest (no module) ---"
/data/local/tmp/kstest 2>&1 | head -3
echo "--- absmod ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
cat /data/local/absmod_probe.out
echo "--- getenforce after ---"
getenforce
echo "--- modules ---"
cat /proc/modules | grep kernelsu
echo "--- kstest after ---"
/data/local/tmp/kstest > /data/local/kstest.out 2>&1
echo "kstest rc=$?"
cat /data/local/kstest.out
chmod 644 /data/local/kstest.out /data/local/ksu_probe.txt /data/local/absmod_probe.out 2>/dev/null
echo "=== POST DONE ==="
sync
