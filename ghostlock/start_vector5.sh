#!/system/bin/sh
echo ===KILL_LSPD===
kill -9 18243 18271 2>&1
sleep 1
ls -l /proc/18243 2>&1 | head -2
echo ===START_VECTOR===
nohup unshare -m sh /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 > /data/local/tmp/vec5.log 2>&1 &
sleep 8
echo ===PS===
ps -A -o PID,NAME 2>/dev/null | grep -iE 'vectord|lspd'
echo ===LOCKHOLDER===
ls -l /proc/*/fd/* 2>/dev/null | grep 'lspd/lock' | head -3