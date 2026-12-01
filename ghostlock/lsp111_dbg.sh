#!/system/bin/sh
echo '=== front-run daemon 8s ==='
runcon u:r:system_server:s0 /system/bin/sh -c 'cd /data/adb/modules/zygisk_lsposed; timeout 8 ./daemon --system-server-max-retry=1 2>&1' 2>&1 | head -40
echo '=== after: proc ==='
ps -A -o PID,NAME 2>/dev/null | grep -i lspd
echo '=== lspd log dir ==='
ls -l /data/adb/lspd/log/ 2>/dev/null | head
echo DONE