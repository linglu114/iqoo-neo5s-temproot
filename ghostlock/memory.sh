#!/system/bin/sh
LOG=/data/local/tmp/memory.out
exec > "$LOG" 2>&1
echo "=== memory experiment $(date) ==="
echo "--- before ---"
cat /data/adb/zygisksu/memory_type 2>/dev/null; echo
znctl status 2>&1 | grep -E "memory_type|zygote_states|inject_state|hook_mode"
echo "--- set memory-type default ---"
znctl memory-type default 2>&1 | head -3
cat /data/adb/zygisksu/memory_type 2>/dev/null; echo
echo "--- restart zygiskd ---"
pkill -9 -f zn-daemon
pkill -9 -f zygiskd
sleep 3
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn2.log 2>&1 &' >/dev/null 2>&1
for i in 1 2 3 4 5 6 7 8 9 10; do sleep 3; [ -f /data/adb/zygisksu/modules_info ] && [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ] && break; done
echo "zn_pids=$(ps -A | grep '[z]n-daemon' | awk '{print $2}' | tr '\n' ' ')"
echo "magic=[$(cat /data/adb/zygisksu/.magic)]"
echo "--- kill zygote ---"
for p in $(pidof zygote64); do kill -9 "$p" 2>/dev/null; echo "killed $p"; done
sleep 60
SS=$(pidof system_server); ZY=$(pidof zygote64)
echo "after: ss=$SS zy=$ZY"
echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "--- settings ---"
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 6
P=$(pidof com.android.settings)
echo "settings=$P libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
echo "--- znctl status ---"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|memory_type|modules"
echo "--- logcat zygisk ---"
logcat -d -s zn-zygisk-loader64:* zn-daemon64:* 2>/dev/null | tail -12
echo "=== memory done ==="
