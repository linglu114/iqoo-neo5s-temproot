#!/system/bin/sh
cd /data/adb/modules/zygisksu || exit 1
nohup sh ./post-fs-data.sh > /data/local/tmp/zn_start.log 2>&1 &
sleep 5
echo "=== after post-fs-data ==="
ps -A | grep -E "zn-daemon|zygiskd"
echo "--- unix sockets ---"
cat /proc/net/unix | grep zn_
echo "--- znctx ---"
od -A d -t x1 /data/adb/zygisksu/znctx 2>/dev/null | head -3
echo "--- log ---"
cat /data/local/tmp/zn_start.log 2>/dev/null | head -20
