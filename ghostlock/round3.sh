#!/system/bin/sh
LOG=/data/local/tmp/round3.out
exec > "$LOG" 2>&1
echo "=== $(date) ==="
echo "mem=$(znctl status | grep memory_type)"
pkill -9 -f zygiskd 2>/dev/null
pkill -9 -f zn-daemon 2>/dev/null
sleep 2
echo "zn_after_kill=$(ps -A | grep -c '[z]n-daemon')"
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn_r3.log 2>&1 &'
i=0
while [ $i -lt 60 ]; do
  n=$(ps -A | grep -c '[z]n-daemon')
  [ "$n" -gt 0 ] && break
  sleep 1; i=$((i+1))
done
echo "zn_ready_after=${i}s zn=${n}"
sleep 30
echo "zn_before_kill=$(ps -A | grep -c '[z]n-daemon')"
ZY=$(pidof zygote64)
echo "kill zygote=$ZY"
for p in $ZY; do kill -9 "$p"; done
sleep 45
SS=$(pidof system_server)
ZY2=$(pidof zygote64)
echo "ss=$SS ppid=$(cut -d' ' -f4 /proc/$SS/stat 2>/dev/null) zy=$ZY2"
echo "zyg_libz=$(grep -c libzygisk /proc/$ZY2/maps 2>/dev/null)"
echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "ss_vec_real=$(grep vector /proc/$SS/maps 2>/dev/null | grep -cE 'zygisk|arm64-v8a|daemon.apk')"
znctl status | grep -E "memory_type|zygote_state|inject_state|hook_mode"
echo "=== DONE ==="
