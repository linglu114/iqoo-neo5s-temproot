#!/system/bin/sh
LOG=/data/local/tmp/step3.out
exec > "$LOG" 2>&1
echo "=== step3 $(date) ==="
echo "before: lspd=$(pidof lspd) ss=$(pidof system_server) zy=$(pidof zygote64) zy_libz=$(grep -c libzygisk /proc/$(pidof zygote64)/maps 2>/dev/null)"
for p in $(pidof lspd); do kill -9 "$p" 2>/dev/null; done
sleep 3
echo "lspd killed -> $(pidof lspd)"
runcon u:r:system_server:s0 sh -c 'nohup unshare -m /system/bin/app_process -Djava.class.path=/data/adb/modules/zygisk_vector/daemon.apk /system/bin --nice-name=lspd org.matrix.vector.daemon.VectorDaemon --system-server-max-retry=3 >/data/local/tmp/lspd_s3.log 2>&1 &'
i=0
while [ $i -lt 40 ]; do
  [ -n "$(pidof lspd)" ] && break
  sleep 1; i=$((i+1))
done
echo "lspd ready after ${i}s pid=$(pidof lspd)"
sleep 20
echo "after 20s: ss=$(pidof system_server) zy=$(pidof zygote64)"
sleep 40
SS=$(pidof system_server)
ZY=$(pidof zygote64)
ZL=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)
SL=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)
SV=$(grep vector /proc/$SS/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)
echo "after 60s: ss=$SS zy=$ZY"
echo "zy_libz=$ZL"
echo "ss_libz=$SL"
echo "ss_vec_real=$SV"
echo "--- ss vector lines ---"
grep vector /proc/$SS/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | head -5
echo "--- lspd log ---"
tail -15 /data/local/tmp/lspd_s3.log 2>/dev/null
echo "--- cli ---"
/data/adb/lspd/cli status 2>&1 | head -4
echo "=== step3 done ==="
