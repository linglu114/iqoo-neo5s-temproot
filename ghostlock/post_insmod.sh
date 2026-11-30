#!/system/bin/sh
echo "=== WHOAMI ==="
id
echo "=== SELINUX ==="
getenforce
echo "=== KVER ==="
uname -r
echo "=== KO INFO ==="
ls -l /data/local/tmp/kernelsu_54.ko
echo "=== INSMOD ==="
insmod /data/local/tmp/kernelsu_54.ko 2>&1
echo "INSMOD_RC=$?"
echo "=== MODULES ==="
cat /proc/modules | grep -i kernelsu
echo "=== DMESG(module) ==="
dmesg | grep -iE "module|kernelsu|Unknown symbol|insmod|vermagic|Exec format" | tail -40
echo "=== END ==="
