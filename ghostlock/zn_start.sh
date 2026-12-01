#!/system/bin/sh
export PATH=/data/adb/modules/zygisksu/bin:$PATH
echo ===STOP===; znctl stop 2>&1
sleep 2
echo ===START===; znctl start 2>&1
sleep 5
echo ===STATUS===; znctl status 2>&1 | head -20
echo ===PS===; ps -A -o PID,NAME 2>/dev/null | grep -E 'zn-daemon|zygote'