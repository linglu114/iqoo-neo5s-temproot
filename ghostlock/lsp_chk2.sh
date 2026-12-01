#!/system/bin/sh
echo '=== lspd logs (top) ==='
ls -lt /data/adb/lspd/log/ 2>/dev/null | head -8
echo '=== tombstones ==='
ls -lt /data/tombstones/ 2>/dev/null | head -5
echo '=== dmesg lspd ==='
dmesg | grep -iE 'lspd|lowmemorykiller|kill' | tail -15
echo '=== znctl ==='
/data/adb/modules/zygisksu/bin/zygiskd status 2>/dev/null | head -12
echo DONE