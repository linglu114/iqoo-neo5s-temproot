#!/system/bin/sh
export PATH=/data/adb/modules/zygisksu/bin:$PATH
echo ===DAEMON_SCRIPT===
cat /data/adb/modules/zygisk_vector/daemon
echo ===ZC_STOP===
znctl stop; sleep 2
znctl start; sleep 5
echo ===STATUS===
znctl status 2>&1 | grep -E 'modules64|modules32|zygote_states'
echo ===INFO===
cat /data/adb/zygisksu/modules_info