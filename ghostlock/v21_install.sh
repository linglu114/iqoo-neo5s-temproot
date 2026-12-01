#!/system/bin/sh
echo '=== kill old daemons ==='
for p in $(ps -A -o PID,NAME 2>/dev/null | grep -E 'lspd|vectord' | awk '{print $1}'); do kill -9 $p 2>/dev/null; done
sleep 1
rm -rf /data/adb/modules/zygisk_lsposed /data/adb/modules_update/zygisk_lsposed
rm -rf /data/adb/modules/zygisk_vector /data/adb/modules_update/zygisk_vector
echo '=== install v2.1 ==='
/data/adb/ksud module install /data/local/tmp/v21.zip 2>&1 | tail -12
echo "INSTALL_RC=$?"
ls /data/adb/modules_update/ 2>/dev/null
if [ -d /data/adb/modules_update/zygisk_vector ]; then
  mkdir -p /data/adb/modules/zygisk_vector
  mv /data/adb/modules_update/zygisk_vector/* /data/adb/modules/zygisk_vector/ 2>/dev/null
  rmdir /data/adb/modules_update/zygisk_vector 2>/dev/null
  rm -f /data/adb/modules/zygisk_vector/update
fi
echo '=== module dir ==='
ls /data/adb/modules/zygisk_vector/ 2>/dev/null
echo '=== rescan zygisk ==='
/data/adb/modules/zygisksu/bin/zygiskd stop 2>/dev/null
mv /data/adb/zygisksu/modules_info /data/adb/zygisksu/modules_info.old3 2>/dev/null
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh >/data/local/tmp/zn3.log 2>&1 &
sleep 6
cat /data/adb/zygisksu/modules_info 2>/dev/null
echo DONE