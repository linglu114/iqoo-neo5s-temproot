#!/system/bin/sh
# merge pending
mv /data/adb/modules_update/zygisk_lsposed/* /data/adb/modules/zygisk_lsposed/ && rmdir /data/adb/modules_update/zygisk_lsposed && rm -f /data/adb/modules/zygisk_lsposed/update
echo MERGE_RC=$?
ls -la /data/adb/modules/zygisk_lsposed/ | head -20
# rescan zygisk modules
/data/adb/modules/zygisksu/bin/zygiskd stop
mv /data/adb/zygisksu/modules_info /data/adb/zygisksu/modules_info.old2 2>/dev/null
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn3.log 2>&1 &
sleep 8
cat /data/adb/zygisksu/modules_info
echo '--- znlog'; cat /data/local/tmp/zn3.log | tail -10
# soft reboot system_server
kill -9 $(pidof system_server)
echo KILLED