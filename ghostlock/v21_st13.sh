#!/system/bin/sh
echo '=== VectorManager lines (first 30) ==='
logcat -d -t 12000 2>/dev/null | grep 'VectorManager' | head -30
echo '=== daemon sockets ==='
ls -la /data/adb/lspd/ 2>/dev/null
echo '=== unix sockets ==='
cat /proc/net/unix 2>/dev/null | grep -E 'lspd|monitor' 
echo DONE