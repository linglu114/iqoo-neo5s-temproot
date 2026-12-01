#!/system/bin/sh
echo "zn procs:"
ps -AZ | grep -E "[z]n-daemon|[z]n-nsdaemon" | head -8
echo "zygiskd files:"
ls -l /data/adb/zygisksu/ 2>&1
echo "magic:"
cat /data/adb/zygisksu/.magic 2>/dev/null; echo
echo "zn_c.log:"
cat /data/local/tmp/zn_c.log 2>/dev/null | tail -10
echo "zygote loader connect: (logcat)"
logcat -d -t 200 2>/dev/null | grep -iE "zn-|zygisk" | tail -15