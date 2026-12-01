#!/system/bin/sh
echo '=== zygisk maps ==='
grep -i zygisk /proc/26227/maps 2>/dev/null | head -8
echo '=== logcat zygisk tags ==='
logcat -d -t 2000 2>/dev/null | grep -iE 'zygisk|zn-|Vector|LSPosed' | tail -25
echo '=== companion procs ==='
ps -A -o PID,NAME 2>/dev/null | grep -E 'zn-|companion'
echo DONE