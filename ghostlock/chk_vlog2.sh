#!/system/bin/sh
echo ===PS===
ps -A -o PID,NAME 2>/dev/null | grep -iE 'vectord|lspd'
echo ===VLOG_TAIL===
tail -25 $(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1) 2>&1