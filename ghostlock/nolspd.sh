#!/system/bin/sh
echo "=== before ==="
ZA=$(pidof lspd); echo "lspd=$ZA"
ZY=$(pidof zygote64); echo "zy=$ZY"
PS1=$(pidof system_server); echo "ss=$PS1"
echo "=== kill lspd ==="
for p in $ZA; do kill -9 "$p" 2>/dev/null && echo "killed lspd $p"; done
sleep 5
echo "=== kill zygote64 ==="
ZYS=$(pidof zygote64)
echo "targets=[$ZYS]"
for p in $ZYS; do kill -9 "$p" 2>/dev/null && echo "killed $p"; done
sleep 55
echo "=== after ==="
ZY=$(pidof zygote64); SS=$(pidof system_server)
echo "zy=$ZY ss=$SS lspd=$(pidof lspd)"
[ -n "$ZY" ] && echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps)"
[ -n "$SS" ] && echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps) ss_vec=$(grep -c vector /proc/$SS/maps)"
echo "=== DONE ==="
