#!/system/bin/sh
LOG=/data/local/tmp/ksudpf.out
exec > "$LOG" 2>&1
echo "=== ksud post-fs-data test $(date) ==="
echo "ksud=$(which ksud 2>/dev/null || ls -l /data/adb/ksud 2>/dev/null)"
echo "--- stop existing zn ---"
pkill -9 -f zn-daemon; pkill -9 -f zygiskd; pkill -9 -f zn-nsdaemon
sleep 3
echo "zn_before=$(ps -A | grep -c '[z]n-daemon')"
echo "--- run ksud post-fs-data ---"
/data/adb/ksud post-fs-data 2>&1 | tail -10
sleep 8
echo "zn_after=$(ps -A | grep -c '[z]n-daemon')"
ps -A -o PID,LABEL,NAME 2>/dev/null | grep -E "zn-|zygiskd" | head -5
echo "magic=[$(cat /data/adb/zygisksu/.magic 2>/dev/null)]"
echo "--- kill zygote ---"
for p in $(pidof zygote64); do kill -9 "$p" 2>/dev/null; echo "killed $p"; done
sleep 60
SS=$(pidof system_server); ZY=$(pidof zygote64)
echo "after: ss=$SS zy=$ZY"
echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 6
P=$(pidof com.android.settings)
echo "settings=$P libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
echo "--- dump-zn ---"
znctl dump-zn --webui 2>&1 | head -3
echo "--- status ---"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|modules"
echo "=== ksudpf done ==="
