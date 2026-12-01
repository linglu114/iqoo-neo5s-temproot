#!/system/bin/sh
cp /data/local/tmp/daemon_file.apk /data/adb/modules/zygisk_lsposed/daemon.apk
cp /data/local/tmp/libdaemon.so /data/adb/modules/zygisk_lsposed/libdaemon.so
chmod 644 /data/adb/modules/zygisk_lsposed/libdaemon.so
for p in $(ps -A -o PID,NAME | grep -E ' lspd$' | awk '{print $1}'); do kill -9 $p 2>/dev/null; done
sleep 1
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
logcat -c 2>/dev/null
nohup ./lspd > /data/local/tmp/lspd_fg7.log 2>&1 &
sleep 8
echo '=== alive? ==='
ps -A -o PID,NAME | grep -E ' lspd$' | head
echo '=== logcat ==='
logcat -d 2>/dev/null | grep -iE 'lspd|LSPosed|AndroidRuntime|Unsatisfied|linker' | head -15
echo '=== out ==='
cat /data/local/tmp/lspd_fg7.log