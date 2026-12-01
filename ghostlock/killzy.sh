#!/system/bin/sh
LOG=/data/local/tmp/killzy.out
exec > "$LOG" 2>&1
echo "=== $(date) ==="
echo "before: zn=$(ps -A | grep -c '[z]n-daemon') lspd=$(pidof lspd) ss=$(pidof system_server)"
for p in $(pidof zygote64); do echo "kill zygote64 $p"; kill -9 "$p"; done
sleep 50
echo "=== after ==="
sh /data/local/tmp/check.sh