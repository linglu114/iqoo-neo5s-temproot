#!/system/bin/sh
pkill -f vectord 2>/dev/null; sleep 1
nohup /data/adb/ksu/bin/busybox unshare --propagation slave -m sh /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 > /data/local/tmp/vec3.log 2>&1 &
sleep 8
echo ===PS===
ps -A -o PID,NAME 2>/dev/null | grep -iE 'vectord'
echo ===LOG===
cat /data/local/tmp/vec3.log 2>&1 | head -20