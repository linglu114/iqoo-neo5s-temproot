#!/system/bin/sh
echo "=== magic ==="
cat /data/adb/zygisksu/.magic 2>/dev/null; echo
echo "=== sockets ==="
grep -iE "zn_" /proc/net/unix | head -10
echo "=== zygote maps zygisk lines ==="
ZY=$(pidof zygote64)
grep -iE "zygisk" /proc/$ZY/maps | head -10
echo "=== logcat zygisk/zn ==="
logcat -d -t 6000 2>/dev/null | grep -iE "zygisk|zn-daemon|zn-nsdaemon|specialize" | tail -45
echo "=== DONE ==="
