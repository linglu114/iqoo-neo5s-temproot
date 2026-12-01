#!/system/bin/sh
# v42: 只读上一轮探针（不 absmod，避免再 panic）
chmod 0644 /data/local/ksu_probe.txt 2>/dev/null
echo "=== PREV probe ==="
cat /data/local/ksu_probe.txt 2>&1
cp /data/local/ksu_probe.txt /data/local/prev_probe.txt 2>/dev/null
chmod 0644 /data/local/prev_probe.txt 2>/dev/null
echo "=== absmod out ==="
cat /data/local/absmod_probe.out 2>&1
echo "=== modules ==="
cat /proc/modules 2>&1 | grep -i kernel
echo "=== READONLY DONE ==="
