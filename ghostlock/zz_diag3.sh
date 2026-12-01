#!/system/bin/sh
echo '=== bugreports ==='
ls -la /data/adb/zygisksu/bugreports/ 2>&1
for f in /data/adb/zygisksu/bugreports/*; do echo "--- $f"; head -60 "$f"; done 2>/dev/null | head -100
echo '=== vector zygisk dir ==='
ls -la /data/adb/modules/zygisk_vector/zygisk/ 2>&1
echo '=== znctx ==='
cat /data/adb/zygisksu/znctx; echo; cat /data/adb/zygisksu/modules_info