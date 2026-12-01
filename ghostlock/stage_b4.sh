#!/system/bin/sh
exec > /data/local/tmp/stage_b4.out 2>&1
date
echo "before: ss=$(pidof system_server) lspd=$(pidof lspd)"
kill -9 $(pidof lspd) 2>/dev/null
sleep 3
rm -f /data/adb/lspd/lock
cd /data/adb/modules/zygisk_vector || exit 1
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/data/local/tmp/vec_b.log 2>&1 &'
echo "launched, sleep 25"
sleep 25
SS=$(pidof system_server)
echo "after: ss=$SS lspd=$(pidof lspd)"
echo "maps_vector=$(grep -c vector /proc/$SS/maps)"
echo "---latest verbose---"
D=$(ls -t /data/adb/lspd/log/verbose_*.log | head -1); echo "$D"
grep -E "VectorDaemon|lateInject|Inject|inject" "$D" | head -20
echo "---vec log---"; cat /data/local/tmp/vec_b.log
echo done
