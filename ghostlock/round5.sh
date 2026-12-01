#!/system/bin/sh
LOG=/data/local/tmp/round5.out
exec > "$LOG" 2>&1
echo "=== round5 $(date) ==="
D=$(pidof zn-daemon); ZY=$(pidof zygote64)
echo "daemon=$D (should exist & be ready) zygote64=$ZY"
echo "magic=[$(cat /data/adb/zygisksu/.magic)]"
echo "znctl_before:"
znctl status 2>&1 | grep -E "zygote_states|inject_state"
echo "--- kill main zygote64 only ---"
for p in $ZY; do
  echo "killing $p"
  kill -9 "$p"
done
sleep 35
ZY2=$(pidof zygote64)
D2=$(pidof zn-daemon)
echo "after: zygote64=$ZY2 daemon=$D2"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|modules64"
echo "zy_libz=$(grep -c libzygisk /proc/$ZY2/maps 2>/dev/null)"
echo "--- start apps ---"
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 8
P=$(pidof com.android.settings)
echo "settings=$P libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
SS=$(pidof system_server)
echo "ss=$SS ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null) ss_vec=$(grep vector /proc/$SS/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)"
echo "=== round5 done ==="
