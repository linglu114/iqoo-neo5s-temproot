#!/system/bin/sh
echo "=== POST absmod ==="
id
getenforce
uname -r
echo "--- try minimal hello54.ko ---"
/data/local/tmp/absmod /data/local/tmp/hello54.ko > /data/local/tmp/hello.out 2>&1
echo "HELLO_RC=$?"
tail -40 /data/local/tmp/hello.out
echo "--- try kernelsu_54.ko ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_54.ko > /data/local/tmp/absmod.out 2>&1
echo "KSU_RC=$?"
tail -50 /data/local/tmp/absmod.out
echo "--- modules ---"
grep -i kernelsu /proc/modules
echo "--- lsmod tail ---"
cat /proc/modules | tail -5
