#!/system/bin/sh
echo '--- system_server ---'
ps -A -o PID,PPID,NAME,ELAPSED 2>/dev/null | grep -iE 'system_server|zygote'
echo '--- services ---'
service check activity 2>&1
service check package 2>&1
echo '--- top activity ---'
dumpsys activity activities 2>&1 | head -3
echo '--- lspd ---'
ps -A -o PID,NAME 2>/dev/null | grep -i lspd
echo DONE