#!/system/bin/sh
echo "=== POST ksu-cfi2 (pstore first) ==="
id
getenforce
uname -r
echo "--- pstore list ---"
ls -l /sys/fs/pstore/ 2>&1
for f in /sys/fs/pstore/*; do
  echo "### DUMP $f"
  cat "$f" 2>&1 | tail -80
done
echo "--- last_kmsg ---"
cat /proc/last_kmsg 2>&1 | tail -30
sync
echo "--- now load ko ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_54.ko > /data/local/tmp/absmod.out 2>&1
echo "KSU_RC=$?"
tail -60 /data/local/tmp/absmod.out
echo "--- /proc/modules ---"
grep -i kernelsu /proc/modules
echo "--- sysfs ---"
cat /sys/module/kernelsu/initstate 2>&1
ls /sys/module/kernelsu/ 2>&1
ls /sys/module/kernelsu/parameters/ 2>&1
echo "--- ksud ---"
/data/local/tmp/ksud debug version 2>&1
/data/local/tmp/ksud debug info 2>&1
echo "--- dmesg filter ---"
dmesg | grep -iE "kernelsu|CFI|init_module|Unknown symbol|disagrees|stack" | tail -40
echo "=== POST END ==="
