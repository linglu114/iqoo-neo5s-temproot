#!/system/bin/sh
/data/adb/ksu/bin/znctl exp_hook disable 2>&1
/data/adb/ksu/bin/znctl status 2>&1 | grep -E "hook_mode|zygote_states"
kill -9 $(pidof zygote64)
echo killed
