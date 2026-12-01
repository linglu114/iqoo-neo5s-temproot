#!/system/bin/sh
echo "enforce=$(getenforce)"
echo "boot=$(cat /proc/sys/kernel/random/boot_id 2>/dev/null | cut -c1-8)"
echo "--- zn_r3.log ---"
cat /data/local/tmp/zn_r3.log 2>/dev/null | tail -15
echo "--- ps daemon ---"
ps -AZ 2>/dev/null | grep -E "zn-daemon|zn-nsdaemon|zygote64" | head -6
echo "--- dmesg avc ---"
dmesg 2>/dev/null | grep -i "avc:" | tail -12
echo "--- dmesg zygisk ---"
dmesg 2>/dev/null | grep -iE "zygisk|v_sig" | tail -8
