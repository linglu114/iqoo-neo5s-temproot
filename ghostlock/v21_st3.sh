#!/system/bin/sh
echo '=== daemon threads ==='
ls /proc/11204/task/ 2>/dev/null | head -20
echo '=== main wchan ==='
cat /proc/11204/task/11204/wchan 2>/dev/null; echo
cat /proc/11204/task/11204/stack 2>/dev/null | head -12
echo '=== logcat framework ==='
logcat -d -t 500 2>/dev/null | grep -iE 'VectorFramework|LSPosedFramework|VectorService|vector: ' | tail -25
echo '=== logcat native daemon ==='
logcat -d -t 500 2>/dev/null | grep -iE 'VectorNativeDaemon|VectorDaemon' | tail -15
echo DONE