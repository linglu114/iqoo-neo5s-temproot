#!/system/bin/sh
OUT=/data/local/tmp/hello.out
{
echo "=== hello dev test $(date) ==="
id
uname -r
getenforce
echo "--- dmesg clear ---"
dmesg -c >/dev/null 2>&1
echo "--- insmod ---"
insmod /data/local/tmp/hello54_dev.ko
echo "INSMOD_RC=$?"
echo "--- modules ---"
cat /proc/modules | grep -i hello
echo "--- dmesg tail ---"
dmesg | tail -30
echo "--- sysfs ---"
ls /sys/module/hello/ 2>&1
} > $OUT 2>&1
sync
cat $OUT
