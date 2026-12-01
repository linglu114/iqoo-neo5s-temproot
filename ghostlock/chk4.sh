#!/system/bin/sh
export PATH=/data/adb/ksu/bin:/system/bin:/system/xbin:/sbin:/vendor/bin
SS=$(ps -A -o PID,NAME | awk '$2=="system_server"{print $1}')
ZY=$(ps -A -o PID,NAME | awk '$2=="zygote64"{print $1}')
echo "zy=$ZY ss=$SS lspd=$(ps -A -o PID,NAME | awk '$2=="lspd"{print $1}')"
echo "--- zy zygisk_vector so ---"
[ -n "$ZY" ] && grep "zygisk_vector/zygisk" /proc/$ZY/maps | head -4
echo "--- ss zygisk_vector so ---"
[ -n "$SS" ] && grep "zygisk_vector/zygisk" /proc/$SS/maps | head -4
echo "--- ss libzygisk ---"
[ -n "$SS" ] && grep "libzygisk" /proc/$SS/maps | head -4
echo "--- ss vector.apk ---"
[ -n "$SS" ] && grep -c "org.matrix.vector" /proc/$SS/maps
echo "=== DONE ==="
