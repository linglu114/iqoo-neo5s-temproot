#!/system/bin/sh
Z=$(pidof zygote64)
echo "zygote=$Z"
echo "--- zygote maps zygisk ---"
grep -i -E "zygisk" /proc/$Z/maps | head -10
echo "--- props ---"
getprop | grep -i -E "zygisk|zn_|kernelsu" | head -20
echo "--- ksu/log ---"
ls -la /data/adb/ksu/log 2>/dev/null
echo "--- zn_start.log ---"
tail -30 /data/local/tmp/zn_start.log 2>/dev/null
echo "--- all zn/zygisk files on data ---"
find /data/adb -maxdepth 3 -name "*zn*" -o -maxdepth 3 -name "*zygisk*" 2>/dev/null | head -30
