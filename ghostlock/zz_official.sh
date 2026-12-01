#!/system/bin/sh
for p in $(ps -A -o PID,NAME | grep -E ' lspd$' | awk '{print $1}'); do kill -9 $p 2>/dev/null; done
sleep 1
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
rm -rf oat
logcat -c 2>/dev/null
echo '=== run official daemon --force ==='
nohup ./daemon --force > /data/local/tmp/daemon_fg1.log 2>&1 &
sleep 45
echo '=== alive? ==='
ps -A -o PID,NAME | grep -E ' lspd$' | head
echo '=== oat dir ==='
ls -lR oat 2>/dev/null | head -10
echo '=== logcat ==='
logcat -d 2>/dev/null | grep -iE 'lspd|LSPosed|daemon|dex2oat|Fatal' | head -20
echo '=== out ==='
cat /data/local/tmp/daemon_fg1.log 2>/dev/null | head -20