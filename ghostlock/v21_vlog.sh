#!/system/bin/sh
L=/data/adb/lspd/log/verbose_2026-12-01T21:17:39.691788.log
echo "=== head ==="
head -30 "$L" 2>/dev/null
echo "=== tail ==="
tail -40 "$L" 2>/dev/null
echo "=== getenforce ==="
getenforce
echo DONE