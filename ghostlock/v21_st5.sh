#!/system/bin/sh
echo '=== fd of daemon ==='
ls -l /proc/11204/fd/ 2>/dev/null | grep -vE 'anon_inode|/dev/null|/dev/ashmem' | head -30
echo '=== all sockets in net ==='
cat /proc/net/unix 2>/dev/null | grep -iE 'lspd|monitor|vector' | head -10
echo '=== system_server so check ==='
grep -c zygisk /proc/7522/maps 2>/dev/null
logcat -d -t 800 2>/dev/null | grep -iE 'zn-daemon|zygisk-loader|loaded zygisk|preloaded' | tail -12
echo DONE