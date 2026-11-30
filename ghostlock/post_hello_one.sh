#!/system/bin/sh
echo "=== POST hello-only ==="
id
getenforce
uname -r
echo "--- load hello54_tm.ko ---"
/data/local/tmp/absmod /data/local/tmp/hello54.ko > /data/local/tmp/hello.out 2>&1
echo "HELLO_RC=$?"
cat /data/local/tmp/hello.out
echo "--- modules ---"
grep -i hello /proc/modules
echo "--- dmesg filter ---"
dmesg | grep -iE "hello54|CFI|cfi_check|module" | tail -30
echo "--- uptime ---"
cat /proc/uptime
