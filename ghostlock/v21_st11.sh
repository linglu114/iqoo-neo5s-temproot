#!/system/bin/sh
echo '=== manager version ==='
dumpsys package org.matrix.vector.manager 2>/dev/null | grep -E 'versionName|versionCode|codePath' | head -5
echo '=== module manager.apk ==='
ls -l /data/adb/modules/zygisk_vector/manager.apk 2>/dev/null
echo '=== manager logcat ==='
logcat -d --pid=6201 2>/dev/null | tail -25
echo DONE