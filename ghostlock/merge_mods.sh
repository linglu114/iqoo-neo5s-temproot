#!/system/bin/sh
for m in zygisksu zygisk_lsposed; do
  if [ -d /data/adb/modules_update/$m ]; then
    mv /data/adb/modules_update/$m/* /data/adb/modules/$m/
    rmdir /data/adb/modules_update/$m
    rm -f /data/adb/modules/$m/update
    echo MERGED $m
  else echo NOMERGE $m; fi
done
echo ===ZY===; ls -l /data/adb/modules/zygisksu
echo ===ZYPFD===; cat /data/adb/modules/zygisksu/post-fs-data.sh 2>&1
echo ===ZYSVC===; cat /data/adb/modules/zygisksu/service.sh 2>&1
echo ===LS===; ls -l /data/adb/modules/zygisk_lsposed
echo ===LSPFD===; cat /data/adb/modules/zygisk_lsposed/post-fs-data.sh 2>&1
echo ===LSSVC===; cat /data/adb/modules/zygisk_lsposed/service.sh 2>&1