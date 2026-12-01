#!/system/bin/sh
pm install -r -g /data/adb/modules/zygisk_lsposed/manager.apk 2>&1 | tail -5
echo RC=$?