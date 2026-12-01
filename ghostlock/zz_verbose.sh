#!/system/bin/sh
L=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1); echo "file=$L"
tail -40 "$L"
echo '=== modules log ==='
M=$(ls -t /data/adb/lspd/log/modules_*.log 2>/dev/null | head -1); echo "file=$M"
tail -20 "$M"