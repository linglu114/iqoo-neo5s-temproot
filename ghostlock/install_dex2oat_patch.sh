#!/system/bin/sh
SRC=/data/local/tmp/daemon_new_aligned.apk
DST=/data/adb/modules/zygisk_vector/daemon.apk
BAK=/data/local/tmp/daemon_v21_orig.apk
if [ ! -f "$BAK" ]; then cp "$DST" "$BAK"; chmod 644 "$BAK"; fi
cp "$SRC" "$DST"
chown root:root "$DST"
chmod 644 "$DST"
echo "REPLACED size=$(stat -c %s "$DST")"
kill -9 $(pidof lspd) 2>/dev/null
sleep 1
rm -f /data/adb/lspd/lock
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/data/local/tmp/vec21b.log 2>&1 &'
sleep 10
echo "PIDOF=$(pidof lspd)"
ls -l /data/adb/lspd/monitor 2>&1
echo "--- launcher log ---"
tail -20 /data/local/tmp/vec21b.log 2>&1
echo "--- latest verbose ---"
L=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1)
echo "LOG=$L"
grep -E "Dex2Oat|wrapper|dex2oat" "$L" 2>/dev/null | tail -20
