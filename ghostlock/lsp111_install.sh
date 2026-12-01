#!/system/bin/sh
KS=/data/adb/ksud
echo '=== kill lspd ==='
for p in /proc/[0-9]*; do pid=${p#/proc/}; c=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null); case "$c" in *lspd*) kill -9 $pid;; esac; done
sleep 1
echo '=== remove old module ==='
rm -rf /data/adb/modules/zygisk_lsposed /data/adb/modules_update/zygisk_lsposed
echo '=== install v1.11.0 ==='
$KS module install /data/local/tmp/lsp1110.zip 2>&1 | tail -20
echo '=== merge pending ==='
ls /data/adb/modules_update/zygisk_lsposed 2>/dev/null | head
if [ -d /data/adb/modules_update/zygisk_lsposed ]; then
  mkdir -p /data/adb/modules/zygisk_lsposed
  mv /data/adb/modules_update/zygisk_lsposed/* /data/adb/modules/zygisk_lsposed/ 2>/dev/null
  rmdir /data/adb/modules_update/zygisk_lsposed 2>/dev/null
  rm -f /data/adb/modules/zygisk_lsposed/update
fi
echo '=== module tree ==='
ls -l /data/adb/modules/zygisk_lsposed/ | head -20
echo DONE