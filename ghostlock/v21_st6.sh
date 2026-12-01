#!/system/bin/sh
echo '=== daemon alive ==='
ps -A -o PID,NAME 2>/dev/null | grep -E 'lspd|vectord'
echo '=== log files ==='
ls -lt /data/adb/lspd/log/ 2>/dev/null | head -6
echo '=== newest verbose tail ==='
L=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1); echo "file=$L"; tail -20 "$L" 2>/dev/null
echo '=== logcat vector/zygisk ==='
logcat -d -t 1000 2>/dev/null | grep -iE 'vectorframework|lsposedframework|zygisk-loader|zn-daemon|loaded zygisk|VectorNative' | tail -20
echo '=== manager proc ==='
ps -A -o PID,NAME 2>/dev/null | grep vector
echo DONE