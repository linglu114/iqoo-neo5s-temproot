#!/system/bin/sh
for p in /proc/[0-9]*; do pid=${p#/proc/}; c=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null); case "$c" in *lspd*) kill -9 $pid;; esac; done
sleep 1
rm -f /data/adb/lspd/lock
rm -rf /data/adb/lspd/log
runcon u:r:system_server:s0 /system/bin/sh -c 'cd /data/adb/modules/zygisk_lsposed && nohup unshare -m /data/adb/modules/zygisk_lsposed/daemon --system-server-max-retry=3 >/dev/null 2>&1 &'
sleep 6
echo '--- A: unshare + abs + cd ---'
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
if ! ps -A -o NAME 2>/dev/null | grep -qi '^lspd'; then
  echo '--- B: no unshare ---'
  runcon u:r:system_server:s0 /system/bin/sh -c 'cd /data/adb/modules/zygisk_lsposed && nohup /data/adb/modules/zygisk_lsposed/daemon --system-server-max-retry=3 >/dev/null 2>&1 &'
  sleep 6
  ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
fi
echo '--- logcat ---'
logcat -d 2>/dev/null | grep -E 'LSPosed' | tail -12
echo DONE