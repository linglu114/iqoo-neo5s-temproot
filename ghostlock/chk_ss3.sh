#!/system/bin/sh
echo '--- procs ---'
ps -A -o PID,PPID,NAME,ELAPSED 2>/dev/null | grep -E 'system_server|zygote64|lspd'
echo '--- LSPosed logcat tail 25 ---'
logcat -d 2>/dev/null | grep -E 'LSPosed' | tail -25
echo '--- znctl not used ---'
echo DONE