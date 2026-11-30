#!/system/bin/sh
chmod 644 /data/local/ksu_probe.txt 2>/dev/null
chmod 644 /data/local/ksu_probe_new.txt 2>/dev/null
dmesg -c >/dev/null 2>&1
echo "=== PREV probe (v19) ==="
cat /data/local/ksu_probe.txt 2>&1
cp /data/local/ksu_probe.txt /data/local/prev_probe_v19.txt 2>/dev/null
chmod 644 /data/local/prev_probe_v19.txt 2>/dev/null
rm -f /data/local/ksu_probe.txt
echo "=== absmod start ==="
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko > /data/local/tmp/absmod_probe.out 2>&1
echo "absmod rc=$?"
sync
echo "=== NEW probe ==="
cat /data/local/ksu_probe.txt 2>&1
sync
