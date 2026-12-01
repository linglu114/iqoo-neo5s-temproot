#!/system/bin/sh
echo '=== daemon sockets ==='
ls -l /proc/11204/fd/ 2>/dev/null | grep socket
echo '=== unix table (all lspd-related) ==='
cat /proc/net/unix 2>/dev/null | grep -iE 'lspd|monitor|vector' 
echo '=== logcat full grep zygisk-loader ==='
logcat -d 2>/dev/null | grep -i 'zygisk-loader' | tail -8
echo '=== logcat full grep VectorDaemon ==='
logcat -d 2>/dev/null | grep -i 'VectorDaemon\|VectorNative\|VectorService' | tail -15
echo DONE