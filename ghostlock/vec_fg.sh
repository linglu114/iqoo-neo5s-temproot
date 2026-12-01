#!/system/bin/sh
cd /data/adb/modules/zygisk_vector || exit 1
runcon u:r:system_server:s0 /system/bin/sh -c 'unshare -m /system/bin/app_process -Djava.class.path=/data/adb/modules/zygisk_vector/daemon.apk /system/bin --nice-name=lspd org.matrix.vector.daemon.VectorDaemon --system-server-max-retry=3' > /data/local/tmp/vec_fg.log 2>&1 &
echo "bg pid=$!"
sleep 10
echo "lspd=$(pidof lspd)"
echo "--- vec_fg.log ---"
cat /data/local/tmp/vec_fg.log 2>&1
echo "--- procs ---"
ps -AZ | grep -E "lspd|app_process" | grep -v grep
echo "--- end ---"
