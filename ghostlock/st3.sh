#!/system/bin/sh
export PATH=/data/adb/ksu/bin:/system/bin:/system/xbin:/sbin:/vendor/bin
echo "=== procs ==="
ps -A -o PID,PPID,NAME,LABEL | grep -E "zygote|system_server|lspd|zn-"
echo "=== maps ==="
SS=$(ps -A -o PID,NAME | awk '$2=="system_server"{print $1}')
ZY=$(ps -A -o PID,NAME | awk '$2=="zygote64"{print $1}')
echo "zy=$ZY ss=$SS"
[ -n "$ZY" ] && echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps)"
[ -n "$SS" ] && echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps) ss_vec=$(grep -c vector /proc/$SS/maps)"
echo "=== pidof check ==="
command -v pidof
ls -l /system/bin/pidof 2>&1
echo "=== settings ==="
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 12
SP=$(ps -A -o PID,NAME | awk -v n=com.android.settings '$2==n{print $1}')
echo "settings=$SP"
[ -n "$SP" ] && echo "settings_libz=$(grep -c libzygisk /proc/$SP/maps)"
echo "=== DONE ==="
