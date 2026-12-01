#!/system/bin/sh
echo '=== zygisksu dir ==='
ls -la /data/adb/zygisksu/ 2>&1 | head -25
echo '=== zn logs ==='
ls -lat /data/adb/zygisksu/logs 2>/dev/null | head -10
for f in /data/adb/zygisksu/logs/*; do echo "--- $f"; tail -20 "$f"; done 2>/dev/null | head -80
echo '=== znctl full ==='
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | tail -30
echo '=== lspd module files ==='
ls -la /data/adb/modules/zygisk_vector/ 2>&1 | head -30