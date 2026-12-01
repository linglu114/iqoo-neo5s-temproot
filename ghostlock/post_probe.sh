#!/system/bin/sh
# v23: 读上一轮探针 + pstore → 清空 → absmod 加载 → 读新探针
chmod 0755 /data/local 2>/dev/null
chmod 0644 /data/local/ksu_probe.txt 2>/dev/null
chmod 0644 /data/local/absmod_probe.out 2>/dev/null
dmesg -c >/dev/null 2>&1
echo "=== PREV probe ==="
cat /data/local/ksu_probe.txt 2>&1
cp /data/local/ksu_probe.txt /data/local/prev_probe.txt 2>/dev/null
chmod 0644 /data/local/prev_probe.txt 2>/dev/null
echo "=== PSTORE ==="
ls -l /sys/fs/pstore/ 2>&1
for f in /sys/fs/pstore/*; do
  [ -f "$f" ] || continue
  echo "--- $f ---"
  head -c 6000 "$f" 2>&1
  echo
done
rm -f /data/local/ksu_probe.txt
touch /data/local/ksu_probe.txt 2>/dev/null
chmod 0666 /data/local/ksu_probe.txt 2>/dev/null
echo "=== absmod start ==="
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
sync
echo "=== NEW probe ==="
cat /data/local/ksu_probe.txt 2>&1
sync
echo "=== POST DONE ==="
