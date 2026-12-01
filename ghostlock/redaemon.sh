#!/system/bin/sh
LOG=/data/local/tmp/redaemon.out
exec > "$LOG" 2>&1
echo "=== restart daemon $(date) ==="
echo "zn_before=$(ps -A | grep -c '[z]n-daemon')"
pkill -9 -f zn-daemon; pkill -9 -f zygiskd
sleep 3
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn4.log 2>&1 &' >/dev/null 2>&1
for i in 1 2 3 4 5 6 7 8 9 10; do sleep 3; [ -f /data/adb/zygisksu/modules_info ] && [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ] && break; done
echo "zn_after=$(ps -A | grep '[z]n-daemon' | awk '{print $2}' | tr '\n' ' ')"
echo "magic=[$(cat /data/adb/zygisksu/.magic)]"
echo "--- start apps ---"
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 8
P=$(pidof com.android.settings)
echo "settings=$P libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
am start -n com.android.chrome >/dev/null 2>&1
sleep 8
C=$(pidof com.android.chrome)
echo "chrome=$C libz=$(grep -c libzygisk /proc/$C/maps 2>/dev/null)"
SS=$(pidof system_server); ZY=$(pidof zygote64)
echo "ss=$SS ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null) ss_vec=$(grep vector /proc/$SS/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)"
echo "zy=$ZY zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
echo "--- znctl status ---"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|modules64"
echo "=== done ==="
