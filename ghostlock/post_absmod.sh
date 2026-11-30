#!/system/bin/sh
echo "=== POST absmod ==="
id
getenforce
uname -r
ls -l /data/local/tmp/kernelsu_54.ko /data/local/tmp/absmod 2>&1
chmod 755 /data/local/tmp/absmod
/data/local/tmp/absmod /data/local/tmp/kernelsu_54.ko > /data/local/tmp/absmod.out 2>&1
echo "ABSMOD_RC=$?"
cat /data/local/tmp/absmod.out
echo "--- modules ---"
grep -i kernelsu /proc/modules
echo "--- dmesg ---"
dmesg | grep -iE "kernelsu|Unknown symbol|vermagic|init_module|exec format" | tail -40
