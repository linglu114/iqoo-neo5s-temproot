#!/system/bin/sh
D=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1)
echo "log=$D"
tail -40 "$D" 2>&1