#!/system/bin/sh
OUT=/data/local/tmp/ksu_dev.out
{
echo "=== ksu dev $(date) ==="
id
uname -r
getenforce
dmesg -c >/dev/null 2>&1
ls -l /data/local/tmp/kernelsu_dev.ko
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko > /data/local/tmp/absmod_dev.out 2>&1
echo "ABSMOD_RC=$?"
tail -50 /data/local/tmp/absmod_dev.out
echo "--- modules ---"
grep -i kernelsu /proc/modules
echo "--- initstate ---"
cat /sys/module/kernelsu/initstate 2>&1
echo "--- params ---"
ls /sys/module/kernelsu/parameters/ 2>&1
echo "--- dmesg ---"
dmesg | tail -60
} > $OUT 2>&1
sync
cat $OUT
