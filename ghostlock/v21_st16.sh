#!/system/bin/sh
ls -la /data/adb/lspd/log/ 2>/dev/null | tail -6
echo '=== modules log tail ==='
M=$(ls -t /data/adb/lspd/log/modules_*.log 2>/dev/null | head -1)
echo "M=$M"
tail -30 "$M" 2>/dev/null
echo DONE