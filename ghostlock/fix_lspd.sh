#!/system/bin/sh
exec 2>&1
echo "=== fix_lspd $(date) ==="
echo "before_lspd=$(ps -A | grep -c '[l]spd')"
ps -A | grep '[l]spd'
pkill -9 lspd 2>/dev/null
sleep 3
echo "after_kill=$(ps -A | grep -c '[l]spd')"

runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisk_vector && exec /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3' >/dev/null 2>&1 < /dev/null &
echo "launched=$(date)"
sleep 25

echo "--- procs"
ps -A | grep -E '[l]spd|[z]n-|zygote64|[s]ystem_server'
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "ss=$SS zy=$ZY"
echo "ss_so=$(grep -c zygisk_vector/zygisk /proc/$SS/maps 2>/dev/null)"
echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "--- cli"
/data/adb/lspd/cli status 2>&1
echo "--- verbose tail"
ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1 | while read f; do tail -20 "$f"; done
echo "=== done $(date) ==="
