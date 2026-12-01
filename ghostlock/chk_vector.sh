#!/system/bin/sh
export PATH=/data/adb/modules/zygisksu/bin:$PATH
znctl status 2>&1 | grep -E 'zygote_states|modules64|modules32|inject_state'
echo ===PS===
ps -A -o PID,NAME 2>/dev/null | grep -iE 'vectord|zn-'
echo ===LOGCAT===
logcat -d -s Vector:* vectord:* 2>/dev/null | tail -5