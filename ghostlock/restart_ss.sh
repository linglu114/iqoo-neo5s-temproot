#!/system/bin/sh
echo ===PS_NOW===
ps -A -o PID,NAME 2>/dev/null | grep -iE 'vectord|lspd'
echo ===KILL_SS===
P=$(pidof system_server); echo SS=$P; kill -9 $P