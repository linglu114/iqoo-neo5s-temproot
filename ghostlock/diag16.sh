#!/system/bin/sh
echo "--- ALL loader logs ---"
logcat -d 2>/dev/null | grep "zn-zygisk-loader" | tail -20
echo "--- count ---"
logcat -d 2>/dev/null | grep -c "zn-zygisk-loader"
echo "--- euid/uid zygote maps libzygisk ---"
Z=$(pidof zygote64)
grep -c libzygisk /proc/$Z/maps
echo "--- status full ---"
/data/adb/ksu/bin/znctl status
