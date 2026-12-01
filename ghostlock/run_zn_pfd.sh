#!/system/bin/sh
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn_pfd.log 2>&1 &
sleep 5
echo ===PS===; ps -A | grep -i zygisk
echo ===LOG===; cat /data/local/tmp/zn_pfd.log 2>&1 | head -30
echo ===CTX===; ls -l /data/adb/zygisksu 2>&1
echo ===DMESG===; dmesg | grep -i -E 'zygisk|zn_' | tail -10