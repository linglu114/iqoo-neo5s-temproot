#!/system/bin/sh
echo ===HOLDERS===
ls -l /proc/*/fd/* 2>/dev/null | grep lspd | head -10
echo ===FLOCK===
flock -n /data/adb/lspd/lock echo flock_ok 2>&1; echo rc=$?
echo ===CMD_PATHS===
ls -l /proc/*/exe 2>/dev/null | grep -i vector | head -5
echo ===PS===
ps -A -o PID,NAME,ARGS 2>/dev/null | grep -iE 'vectord|app_process' | head -10