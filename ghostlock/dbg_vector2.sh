#!/system/bin/sh
cd /data/adb/modules/zygisk_vector
unshare -m /system/bin/app_process -Djava.class.path=/data/adb/modules/zygisk_vector/daemon.apk /system/bin --nice-name=vectord org.matrix.vector.daemon.VectorDaemon --system-server-max-retry=1 2>&1 | head -40
echo ===RC=$?===