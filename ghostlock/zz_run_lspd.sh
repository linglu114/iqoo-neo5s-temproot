#!/system/bin/sh
cd /data/adb/modules/zygisk_lsposed || exit 1
rm -rf /data/adb/lspd/lock
timeout 20 ./lspd > /data/local/tmp/lspd_fg.log 2>&1
echo "RC=$?"
echo '=== fg log ==='
cat /data/local/tmp/lspd_fg.log
echo '=== lspd log dir ==='
ls -lat /data/adb/lspd/log/ 2>/dev/null | head -5