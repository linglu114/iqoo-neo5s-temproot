#!/system/bin/sh
echo ===UNSHARE===
unshare -m echo unshare_ok 2>&1
echo ===DIRECT_RUN===
timeout 8 sh /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=1 2>&1 | head -20
echo ===RC=$?===
echo ===PS_AFTER===
ps -A -o PID,NAME 2>/dev/null | grep -iE 'vectord|app_process' | head -5