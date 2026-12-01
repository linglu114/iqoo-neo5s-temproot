#!/system/bin/sh
echo '=== kill manager ==='
kill -9 6201 2>/dev/null; sleep 1
echo '=== install v2.1 manager ==='
pm install -r -g /data/adb/modules/zygisk_vector/manager.apk 2>&1 | tail -3
echo '=== version ==='
dumpsys package org.matrix.vector.manager 2>/dev/null | grep -E 'versionName=|versionCode=' | head -3
echo DONE