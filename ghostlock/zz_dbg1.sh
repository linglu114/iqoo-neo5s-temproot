#!/system/bin/sh
echo '=== kill leftovers ==='
for p in $(ps -A -o PID,NAME | grep -E ' lspd$' | awk '{print $1}'); do kill -9 $p 2>/dev/null; done
sleep 1
echo '=== linker --list test ==='
/apex/com.android.runtime/bin/linker64 --list /data/adb/modules/zygisk_lsposed/daemon.apk!/lib/arm64-v8a/libdaemon.so 2>&1 | head -5; echo "LINKRC=$?"
echo '=== start lspd ==='
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
logcat -c 2>/dev/null
nohup ./lspd > /data/local/tmp/lspd_fg6.log 2>&1 &
sleep 6
echo '=== alive? ==='
ps -A -o PID,NAME | grep -E ' lspd$' | head
echo '=== new tombstone ==='
T=$(ls -t /data/tombstones/tombstone_* 2>/dev/null | head -1)
grep -E 'Cmdline|signal|fault addr|lr |sp |pc ' "$T" | head -8