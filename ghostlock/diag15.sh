#!/system/bin/sh
echo "zygote=$(pidof zygote64) ss=$(pidof system_server)"
/data/adb/ksu/bin/znctl status 2>&1 | grep -E "zygote_states|inject_state|modules"
am start -a android.settings.SETTINGS >/dev/null 2>&1
sleep 6
P=$(pidof com.android.settings)
echo "settings=$P libzygisk=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
/data/adb/ksu/bin/znctl dump-zn 2>&1 | head -12
logcat -d 2>/dev/null | grep -E "zn-zygisk-loader|zn-daemon|avc.*zygisk" | tail -12
