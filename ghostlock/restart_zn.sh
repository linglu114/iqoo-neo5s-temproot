#!/system/bin/sh
echo "=== before ==="
ps -A | grep -E "zn-daemon|zygiskd"
echo "=== kill old daemon ==="
pkill -9 -f "bin/zygiskd"
pkill -9 -f "zn-daemon"
sleep 1
cd /data/adb/modules/zygisksu || exit 1
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
export ZYGISK_ENABLED=1
nohup ./bin/zygiskd daemon > /data/local/tmp/zn_daemon.log 2>&1 &
sleep 4
echo "=== after ==="
ps -A | grep -E "zn-daemon|zygiskd"
echo "--- unix sockets ---"
cat /proc/net/unix | grep zn_
echo "--- znctx ---"
od -A d -t x1 /data/adb/zygisksu/znctx 2>/dev/null | head -3
echo "--- daemon log ---"
cat /data/local/tmp/zn_daemon.log 2>/dev/null | head -20
