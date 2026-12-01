#!/system/bin/sh
set -x
# stop vector daemon
for p in $(pidof vectord); do kill -9 $p; done
# kill old lsposed v1.9.2 native daemon
for p in $(ls /proc | grep -E '^[0-9]+$'); do
  c=$(cat /proc/$p/cmdline 2>/dev/null | tr '\0' ' ')
  case "$c" in *lspd*) echo "kill lspd pid=$p cmd=$c"; kill -9 $p;; esac
done
sleep 1
# remove vector module + old lsposed module
rm -rf /data/adb/modules/zygisk_vector /data/adb/modules_update/zygisk_vector
rm -rf /data/adb/modules/zygisk_lsposed /data/adb/modules_update/zygisk_lsposed
ls /data/adb/modules/
# install LSPosed v2.2.2
/data/adb/ksud module install /data/local/tmp/LSPosed-v2.2.2.zip
echo INSTALL_RC=$?
ls -la /data/adb/modules/zygisk_lsposed/ 2>&1 | head -5
ls -la /data/adb/modules_update/zygisk_lsposed/ 2>&1 | head -5