#!/system/bin/sh
export PATH=/data/adb/ksu/bin:/system/bin:/system/xbin:/sbin:/vendor/bin
echo "=== ss vector maps ==="
SS=$(ps -A -o PID,NAME | awk '$2=="system_server"{print $1}')
grep vector /proc/$SS/maps | head -6
echo "=== start lspd ==="
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/dev/null 2>&1 &'
sleep 18
echo "lspd=$(ps -A -o PID,NAME | awk '$2=="lspd"{print $1}')"
SS2=$(ps -A -o PID,NAME | awk '$2=="system_server"{print $1}')
echo "ss=$SS2"
echo "ss_vec=$(grep -c vector /proc/$SS2/maps) ss_libz=$(grep -c libzygisk /proc/$SS2/maps)"
echo "=== cli status ==="
/data/adb/lspd/cli status 2>&1
echo "=== bridge log ==="
logcat -d -t 3000 2>/dev/null | grep -i "VectorZygiskBridge" | tail -6
echo "=== DONE ==="
