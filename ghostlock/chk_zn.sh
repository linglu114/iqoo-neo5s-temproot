#!/system/bin/sh
echo "--- zn procs ---"
ps -A -o PID,NAME 2>/dev/null | grep -iE "zn-|zygisk|lspd|zygote" | head -20
echo "--- logcat zn ---"
logcat -d 2>/dev/null | grep -iE "^.*zn-|zygisk" | tail -20 | cut -c1-220
echo "--- ksu log dir ---"
ls -lt /data/adb/ksu/log/ 2>&1 | head -8
