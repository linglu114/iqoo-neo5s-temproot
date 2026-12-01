#!/system/bin/sh
echo '=== logs ==='
ls -l /data/adb/lspd/log/ | tail -6
L=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1)
echo "latest=$L"
tail -40 "$L" 2>/dev/null
echo '=== proc state ==='
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo '=== sockets ==='
ls -l /data/adb/lspd/monitor /data/adb/lspd/zn_monitor 2>/dev/null
echo DONE