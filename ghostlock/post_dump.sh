#!/system/bin/sh
echo "=== POST DUMP START ==="
getenforce
uname -r
rm -f /data/local/tdump.txt
/data/local/tmp/absmod /data/local/tmp/tdump_dev.ko > /data/local/absmod_td.out 2>&1
echo "absmod td rc=$?"
cat /data/local/absmod_td.out
ls -l /data/local/tdump.txt 2>&1
chmod 644 /data/local/tdump.txt 2>/dev/null
echo "=== TD DUMP ==="
cat /data/local/tdump.txt 2>&1
echo "=== TD DUMP END ==="
sync
