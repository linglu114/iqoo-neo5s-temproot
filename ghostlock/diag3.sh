#!/system/bin/sh
ZY=$(pidof zygote64)
echo "zy=$ZY"
echo "--- zygote maps zygisk ---"
grep -i zygisk /proc/$ZY/maps 2>/dev/null | head -5
echo "--- logcat loader ---"
logcat -d -t 2000 2>/dev/null | grep -iE "zygisk-loader|zn-nsdaemon|failed to connect|inject|GetLinker|GetMemoryType" | tail -25
