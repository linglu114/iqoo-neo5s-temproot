#!/system/bin/sh
echo "after: zygote64=$(pidof zygote64) ss=$(pidof system_server)"
/data/adb/ksu/bin/znctl status 2>&1 | grep -E "zygote_states|inject_state"
logcat -d 2>/dev/null | grep -E "zn-zygisk-loader|zn-daemon" | tail -12
