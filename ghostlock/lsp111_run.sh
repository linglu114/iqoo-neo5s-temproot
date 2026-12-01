#!/system/bin/sh
echo '=== rescan zygisk modules ==='
/data/adb/modules/zygisksu/bin/zygiskd stop 2>/dev/null
sleep 1
mv /data/adb/zygisksu/modules_info /data/adb/zygisksu/modules_info.old3 2>/dev/null
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn3.log 2>&1 &
sleep 6
echo '--- modules_info ---'
cat /data/adb/zygisksu/modules_info 2>/dev/null
echo '=== start v1.11.0 daemon ==='
rm -f /data/adb/lspd/lock
rm -rf /data/adb/lspd/log
cd /data/adb/modules/zygisk_lsposed
nohup unshare -m sh -c '/data/adb/modules/zygisk_lsposed/daemon --system-server-max-retry=3' > /data/local/tmp/lsp111.log 2>&1 &
sleep 8
echo '--- proc ---'
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo '--- log ---'
tail -15 /data/local/tmp/lsp111.log 2>/dev/null
echo '--- lspd dir ---'
ls -l /data/adb/lspd/ 2>/dev/null | head
echo DONE