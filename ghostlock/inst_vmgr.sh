#!/system/bin/sh
pm install -r -g /data/adb/modules/zygisk_vector/manager.apk 2>&1 | tail -3
cmd package resolve-activity --brief org.matrix.vector.manager 2>&1 | tail -3