#!/system/bin/sh
Z=$(pidof zygote64); S=$(pidof system_server)
echo "zygote64=$Z ss=$S daemon=15239"
for p in 15239 $Z $S 1; do
  echo "pid $p ns/net -> $(readlink /proc/$p/ns/net 2>/dev/null)  ns/mnt -> $(readlink /proc/$p/ns/mnt 2>/dev/null)"
done
echo "--- daemon environ ---"
tr '\0' '\n' < /proc/15239/environ 2>/dev/null | head -20
echo "--- zygote environ (zygisk related) ---"
tr '\0' '\n' < /proc/$Z/environ 2>/dev/null | grep -i -E "zygisk|zn" | head -20
echo "--- post-fs-data.sh ---"
cat /data/adb/modules/zygisksu/post-fs-data.sh
