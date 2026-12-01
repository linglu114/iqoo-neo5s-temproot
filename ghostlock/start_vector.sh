#!/system/bin/sh
nohup sh /data/adb/modules/zygisk_vector/service.sh > /data/local/tmp/vec_daemon.log 2>&1 &
sleep 4
echo ===PS===; ps -A -o PID,NAME 2>/dev/null | grep -iE 'vector|daemon|lspd|zn-'
echo ===LOG===; cat /data/local/tmp/vec_daemon.log 2>&1 | head -10
echo ===ZN===; /data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | grep -E 'zygote_states|modules64|modules32'
P=$(pidof system_server); echo KILL system_server=$P; kill -9 $P