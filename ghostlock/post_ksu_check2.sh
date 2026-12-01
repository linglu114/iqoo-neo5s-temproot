#!/system/bin/sh
echo "=== POST ksu dmesg start ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
getenforce
echo "--- baseline kstest ---"
/data/local/tmp/kstest 2>&1 | head -3
echo "--- dmesg before absmod (tail 5) ---"
dmesg 2>&1 | tail -5
echo "--- absmod ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
tail -3 /data/local/absmod_probe.out
echo "--- getenforce ---"
getenforce
echo "--- dmesg after absmod (kernelsu/kprobe) ---"
dmesg 2>&1 | grep -iE "kernelsu|kprobe|reboot|ksu" | tail -30
echo "--- kstest after ---"
/data/local/tmp/kstest > /data/local/kstest.out 2>&1
echo "kstest rc=$?"
cat /data/local/kstest.out
echo "--- dmesg tail after kstest ---"
dmesg 2>&1 | tail -15
chmod 644 /data/local/kstest.out /data/local/ksu_probe.txt /data/local/absmod_probe.out 2>/dev/null
echo "=== POST DONE ==="
sync
