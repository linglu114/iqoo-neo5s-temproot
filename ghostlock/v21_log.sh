#!/system/bin/sh
echo '=== log dir ==='
ls -lt /data/adb/lspd/log/ 2>/dev/null | head -5
L=$(ls -t /data/adb/lspd/log/*.log 2>/dev/null | head -1); echo "file=$L"
tail -40 "$L" 2>/dev/null
echo '=== ps lspd ==='
ps -A -o PID,PPID,NAME 2>/dev/null | grep -E 'lspd'
echo DONE