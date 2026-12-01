#!/system/bin/sh
LOG=/data/local/tmp/step2.out
exec > "$LOG" 2>&1
echo "=== step2 $(date) ==="
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "before: ss=$SS zy=$ZY zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
for p in $SS; do kill -9 "$p" 2>/dev/null; done
sleep 55
SS2=$(pidof system_server)
ZY2=$(pidof zygote64)
ZL=$(grep -c libzygisk /proc/$ZY2/maps 2>/dev/null)
SL=$(grep -c libzygisk /proc/$SS2/maps 2>/dev/null)
SV=$(grep vector /proc/$SS2/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)
echo "after: ss=$SS2 zy=$ZY2"
echo "zy_libz=$ZL"
echo "ss_libz=$SL"
echo "ss_vec_real=$SV"
echo "--- vector lines in ss ---"
grep vector /proc/$SS2/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | head -5
echo "--- cli ---"
/data/adb/lspd/cli status 2>&1 | head -4
echo "=== step2 done ==="
