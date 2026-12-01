#!/system/bin/sh
am start -n org.matrix.vector.manager/.ui.MainActivity >/dev/null 2>&1
sleep 3
input keyevent KEYCODE_WAKEUP
input keyevent 82
sleep 1
screencap -p /data/local/tmp/v_home.png
input tap 393 2327
sleep 2
screencap -p /data/local/tmp/v_mod.png
echo done
