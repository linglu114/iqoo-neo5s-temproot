#!/system/bin/sh
echo ===UPD===; ls /data/adb/modules_update 2>&1
if [ -d /data/adb/modules_update/zygisk_vector ]; then
  mv /data/adb/modules_update/zygisk_vector/* /data/adb/modules/zygisk_vector/
  rmdir /data/adb/modules_update/zygisk_vector
  rm -f /data/adb/modules/zygisk_vector/update
  echo MERGED
fi
echo ===MOD===; ls -l /data/adb/modules/zygisk_vector
echo ===OLD===; ls /data/adb/modules/zygisk_lsposed/disable 2>&1