#!/system/bin/sh
echo '--- procs ---'
ps -A -o PID,PPID,NAME 2>/dev/null | grep -E 'zygote|system_server|lspd|zn-' | head -15
echo '--- crash buffer tail ---'
logcat -d -b crash 2>/dev/null | tail -40
echo DONE