#!/system/bin/sh
LOG=/data/local/tmp/restartss.out
exec > "$LOG" 2>&1
echo "=== $(date) ==="
SS=$(pidof system_server)
echo "kill ss=$SS"
kill -9 "$SS"
sleep 60
echo "=== after ==="
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "ss=$SS ppid=$(cut -d" " -f4 /proc/$SS/stat 2>/dev/null) zy=$ZY"
echo "zyg_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "ss_vec=$(grep -c vector /proc/$SS/maps 2>/dev/null)"
echo "lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"