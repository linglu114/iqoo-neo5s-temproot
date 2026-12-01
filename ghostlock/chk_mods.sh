#!/system/bin/sh
echo ===LS===; ls -l /data/adb/modules
echo ===ZY===; ls -l /data/adb/modules/zygisksu | head -20
echo ===ZY-PFD===; cat /data/adb/modules/zygisksu/post-fs-data.sh 2>&1
echo ===ZY-SVC===; cat /data/adb/modules/zygisksu/service.sh 2>&1 | head -30
echo ===LS-LS===; ls -l /data/adb/modules/zygisk_lsposed | head -20
echo ===LS-PFD===; cat /data/adb/modules/zygisk_lsposed/post-fs-data.sh 2>&1