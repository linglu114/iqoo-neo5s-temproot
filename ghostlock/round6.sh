#!/system/bin/sh
LOG=/data/local/tmp/round6.out
exec > "$LOG" 2>&1
echo "=== round6 hook_mode default $(date) ==="
echo "--- remove experimental_hook ---"
rm -f /data/adb/zygisksu/experimental_hook
ls /data/adb/zygisksu/system/ 2>/dev/null
echo "--- restart daemon (default config) ---"
pkill -9 -f zn-daemon; pkill -9 -f zygiskd; pkill -9 -f zn-nsdaemon
sleep 3
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn6.log 2>&1 &' >/dev/null 2>&1
for i in $(seq 1 12); do sleep 3; [ -f /data/adb/zygisksu/modules_info ] && [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ] && break; done
echo "daemon=$(pidof zn-daemon) magic=[$(cat /data/adb/zygisksu/.magic)]"
echo "znctl_after_start:"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|memory_type|linker"
echo "--- kill zygote ---"
for p in $(pidof zygote64); do kill -9 "$p"; echo "killed $p"; done
sleep 40
ZY=$(pidof zygote64); D=$(pidof zn-daemon)
echo "after: zygote64=$ZY daemon=$D"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode"
echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 8
P=$(pidof com.android.settings)
echo "settings=$P libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
SS=$(pidof system_server)
echo "ss=$SS ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "=== round6 done ==="
