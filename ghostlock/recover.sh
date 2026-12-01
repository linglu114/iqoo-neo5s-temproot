#!/system/bin/sh
exec 2>&1
echo "=== recover $(date) ==="
echo "boot=$(cat /proc/sys/kernel/random/boot_id)"
echo "daemon=$(ps -A | grep -c '[z]n-daemon')"
setsid sh /data/local/tmp/injector.sh > /data/local/tmp/injector.out 2>&1 < /dev/null &
echo "injector_pid=$!"
sleep 3
echo "killing zygote64=$(pidof zygote64)"
for p in $(pidof zygote64); do kill -9 "$p" 2>/dev/null && echo "killed $p"; done
echo "=== fired $(date)"
