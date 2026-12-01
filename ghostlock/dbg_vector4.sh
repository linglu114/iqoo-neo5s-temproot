#!/system/bin/sh
logcat -c 2>/dev/null
cd /data/adb/modules/zygisk_vector
export LD_PRELOAD=/data/local/tmp/libtracefix.so
timeout 12 unshare -m /system/bin/app_process -Djava.class.path=/data/adb/modules/zygisk_vector/daemon.apk /system/bin --nice-name=vectord org.matrix.vector.daemon.VectorDaemon --system-server-max-retry=1 2>&1 | head -20
echo RC=$?
sleep 1
logcat -d 2>/dev/null | grep -iE 'vectord|VectorDaemon|System  :' | tail -25