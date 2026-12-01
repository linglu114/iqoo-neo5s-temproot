#!/system/bin/sh
V=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1)
echo "verbose=$V"
echo "--- tail 60 ---"
tail -60 "$V" 2>/dev/null
