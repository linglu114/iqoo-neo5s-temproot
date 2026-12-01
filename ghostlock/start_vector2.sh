#!/system/bin/sh
nohup unshare -m sh /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 > /data/local/tmp/vec.log 2>&1 &
sleep 5
echo ===PS===
ps -A -o PID,NAME 2>/dev/null | grep -iE 'vectord|vector'
echo ===LOG===
cat /data/local/tmp/vec.log 2>&1 | head -10
P=$(pidof system_server)
echo KILL=$P
kill -9 $P