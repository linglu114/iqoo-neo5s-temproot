#!/system/bin/sh
exec > /data/local/tmp/stage_b2.out 2>&1
echo "=== start ==="
date
echo "before: zygote64=$(pidof zygote64) ss=$(pidof system_server) lspd=$(pidof lspd)"
kill -9 $(pidof lspd) 2>/dev/null
sleep 2
rm -f /data/adb/lspd/lock
cd /data/adb/modules/zygisk_vector
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup unshare --propagation slave -m ./daemon --system-server-max-retry=5 >/data/local/tmp/vec_b.log 2>&1 &'
echo "daemon launched, sleep 45"
sleep 45
SS=$(pidof system_server)
echo "after: zygote64=$(pidof zygote64) ss=$SS lspd=$(pidof lspd)"
if [ -n "$SS" ]; then echo "maps_vector=$(grep -c vector /proc/$SS/maps)"; fi
/data/adb/lspd/cli status
echo "---lspd logs---"
ls -t /data/adb/lspd/log/verbose_*.log | head -2
D=$(ls -t /data/adb/lspd/log/verbose_*.log | head -1)
tail -15 "$D"
echo "=== done ==="
