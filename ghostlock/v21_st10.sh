#!/system/bin/sh
echo '=== cli status ==='
/data/adb/lspd/cli status 2>&1 | head -20
echo '=== manager logcat ==='
logcat -d -t 3000 2>/dev/null | grep -iE 'vector|manager' | tail -25
echo '=== daemon alive ==='
ps -A -o PID,NAME 2>/dev/null | grep lspd
echo DONE