#!/system/bin/sh
echo "--- exp_hook enable ---"
/data/adb/ksu/bin/znctl exp_hook enable 2>&1
echo "--- start settings ---"
am start -a android.settings.SETTINGS >/dev/null 2>&1
sleep 6
echo "--- dump-zn ---"
/data/adb/ksu/bin/znctl dump-zn 2>&1 | head -25
echo "--- settings proc ---"
P=$(pidof com.android.settings)
echo "settings pid=$P"
grep -c libzygisk /proc/$P/maps 2>/dev/null
