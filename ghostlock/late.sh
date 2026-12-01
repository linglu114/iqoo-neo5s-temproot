#!/system/bin/sh
LOG=/data/local/tmp/late.out
exec > "$LOG" 2>&1
echo "=== $(date) ==="
echo "lspd_before=$(pidof lspd) ss=$(pidof system_server)"
for p in $(pidof lspd); do kill -9 "$p"; done
sleep 2
echo "lspd_after_kill=$(pidof lspd)"
runcon u:r:system_server:s0 sh -c 'nohup unshare -m /system/bin/app_process -Djava.class.path=/data/adb/modules/zygisk_vector/daemon.apk /system/bin --nice-name=lspd org.matrix.vector.daemon.VectorDaemon --late-inject --system-server-max-retry=3 >/data/local/tmp/lspd_late.log 2>&1 &'
sleep 25
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "lspd=$(pidof lspd) ss=${SS} zy=${ZY}"
echo "ss_libz=$(grep -c libzygisk /proc/${SS}/maps 2>/dev/null)"
echo "ss_vec_real=$(grep vector /proc/${SS}/maps 2>/dev/null | grep -cE 'zygisk|arm64-v8a|daemon.apk')"
echo "--- lspd_late.log ---"
tail -25 /data/local/tmp/lspd_late.log 2>/dev/null
echo "--- cli ---"
/data/adb/lspd/cli status 2>&1 | head -4
echo "=== DONE ==="
