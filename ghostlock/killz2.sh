#!/system/bin/sh
echo "before: zygote64=$(pidof zygote64) daemon=$(pidof zn-daemon)"
cat /data/adb/zygisksu/.magic
kill -9 $(pidof zygote64)
echo killed
