#!/system/bin/sh
export PATH=/data/adb/modules/zygisksu/bin:$PATH
znctl stop 2>&1
sleep 3
mv /data/adb/zygisksu/modules_info /data/adb/zygisksu/modules_info.old 2>/dev/null
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn2.log 2>&1 &
sleep 6
echo ===INFO===
cat /data/adb/zygisksu/modules_info 2>&1
echo ===STATUS===
znctl status 2>&1 | grep -E 'modules64|modules32|zygote_states'
echo ===PS===
ps -A -o PID,NAME 2>/dev/null | grep -E 'zn-daemon'