#!/system/bin/sh
echo "=== POST ksu-cfi ==="
id
getenforce
uname -r
ls -l /data/local/tmp/kernelsu_54.ko
/data/local/tmp/absmod /data/local/tmp/kernelsu_54.ko > /data/local/tmp/absmod.out 2>&1
echo "KSU_RC=$?"
tail -60 /data/local/tmp/absmod.out
echo "--- /proc/modules ---"
grep -i kernelsu /proc/modules
echo "--- sysfs ---"
cat /sys/module/kernelsu/initstate 2>&1
ls /sys/module/kernelsu/ 2>&1
ls /sys/module/kernelsu/parameters/ 2>&1
echo "--- /dev ---"
ls -l /dev/kernelsu 2>&1
echo "--- ksud ---"
/data/local/tmp/ksud debug version 2>&1
/data/local/tmp/ksud debug info 2>&1
echo "--- dmesg filter ---"
dmesg | grep -iE "kernelsu|CFI|init_module|Unknown symbol|disagrees|module_layout" | tail -40
echo "=== POST END ==="
