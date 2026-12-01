#!/system/bin/sh
LOG=/data/local/tmp/post_prod2.out
exec > "$LOG" 2>&1
echo "=== POST PROD2 start $(date) ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
echo "enforce_before=$(getenforce)"
echo "uname_before=$(uname -s)"
/data/local/tmp/absmod /data/local/tmp/fixuts_dev.ko > /data/local/fixuts.out 2>&1
echo "fixuts_rc=$?"
cat /data/local/fixuts.out
echo "uname_after=$(uname -s)"
/data/local/tmp/absmod /data/local/tmp/kernelsu_prod.ko allow_shell=1 > /data/local/absmod_prod.out 2>&1
echo "absmod_rc=$?"
tail -3 /data/local/absmod_prod.out
echo "--- modules ---"
cat /proc/modules | grep -iE "kernelsu|fixuts"
mkdir -p /data/adb
cp /data/local/tmp/ksud /data/adb/ksud
chmod 755 /data/adb/ksud
echo "--- zygiskd rescan + start ---"
/data/adb/modules/zygisksu/bin/zygiskd stop 2>/dev/null
kill -9 $(pidof zygiskd64) 2>/dev/null
kill -9 $(pidof zn-daemon) 2>/dev/null
sleep 2
rm -f /data/adb/zygisksu/modules_info
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn_prod.log 2>&1 &
sleep 8
echo "--- modules_info ---"
cat /data/adb/zygisksu/modules_info
echo "--- zn status ---"
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | grep -E "modules|zygote_states|inject_state|root_status|err"
echo "--- start Vector daemon ---"
kill -9 $(pidof lspd) 2>/dev/null
sleep 1
rm -f /data/adb/lspd/lock
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/data/local/tmp/vecprod.log 2>&1 &'
sleep 10
echo "lspd_pid=$(pidof lspd)"
ls -l /data/adb/lspd/monitor 2>&1
echo "dex2oat_mounts=$(grep -c dex2oat /proc/mounts)"
echo "--- soft reboot ---"
sync
kill -9 $(pidof system_server)
echo "KILLED_SYSTEM_SERVER"
sleep 3
echo "=== POST PROD2 DONE $(date) ==="
