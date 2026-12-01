#!/system/bin/sh
echo "=== up: $(cut -d' ' -f1 /proc/uptime) bootid: $(cat /proc/sys/kernel/random/boot_id) ==="
echo "=== modules ==="
cat /proc/modules
echo "=== znctl status ==="
/data/adb/ksu/bin/znctl status 2>&1
echo "=== procs ==="
ps -AZ 2>/dev/null | grep -E "zygisk|zn-|lspd|zygote|system_server" | grep -v grep
echo "=== lspd cli status ==="
/data/adb/lspd/cli status 2>&1
echo "=== maps ==="
SS=$(pidof system_server); Z=$(pidof zygote64)
echo "ss=$SS zygote64=$Z"
echo "vector_in_ss=$(grep -c vector /proc/$SS/maps 2>/dev/null)"
echo "libzygisk_in_ss=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "libzygisk_in_zygote=$(grep -c libzygisk /proc/$Z/maps 2>/dev/null)"
echo "=== modules dir ==="
ls -l /data/adb/modules 2>&1
echo "--- modules_update ---"
ls -l /data/adb/modules_update 2>&1
echo "=== lspd log tail ==="
for f in $(ls -t /data/adb/lspd/log/*.log 2>/dev/null | head -2); do echo "--- $f"; tail -25 "$f"; done 2>&1
echo "=== tmp out ==="
ls -lt /data/local/tmp/*.out 2>&1 | head -12
echo "=== post_prod2 tail ==="
tail -25 /data/local/tmp/post_prod2.out 2>&1
echo "=== chk2 tail ==="
tail -35 /data/local/tmp/chk2.out 2>&1
echo "=== pipeline.log tail ==="
tail -80 "/sdcard/Android/data/com.ne5s.toolbox/files/pipeline.log" 2>&1
echo "=== DONE ==="
