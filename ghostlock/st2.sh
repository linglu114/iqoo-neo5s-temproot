#!/system/bin/sh
Z=/data/adb/ksu/bin/znctl
echo "=== znctl ==="
$Z status | grep -E "linker|hook_mode|memory_type|zygote_states|zygote_state_0|zygote_state_1"
echo "=== pids ==="
ZY=$(pidof zygote64); SS=$(pidof system_server)
echo "zy=$ZY ss=$SS"
[ -n "$ZY" ] && echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps)"
[ -n "$SS" ] && echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps) ss_vec=$(grep -c vector /proc/$SS/maps)"
echo "=== procs ==="
ps -A -o PID,PPID,NAME,LABEL | grep -E "zn-|zygote|system_server" | head -20
echo "=== settings ==="
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 10
SP=$(pidof com.android.settings)
echo "settings=$SP"
[ -n "$SP" ] && echo "settings_libz=$(grep -c libzygisk /proc/$SP/maps)"
echo "=== DONE ==="
