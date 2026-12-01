#!/system/bin/sh
Z=$(pidof zygote64)
echo "zygote=$Z ss=$(pidof system_server)"
grep -c libzygisk /proc/$Z/maps
/data/adb/ksu/bin/znctl status 2>&1 | grep -E "zygote_states|hook_mode|inject"
am start -a android.settings.SETTINGS >/dev/null 2>&1; sleep 6
P=$(pidof com.android.settings); echo "settings=$P libzygisk=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
/data/adb/ksu/bin/znctl dump-zn 2>&1 | head -8
logcat -d 2>/dev/null | grep "zn-zygisk-loader" | tail -6
