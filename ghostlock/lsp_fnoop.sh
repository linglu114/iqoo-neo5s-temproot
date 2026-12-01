#!/system/bin/sh
echo '=== before ==='
ps -A -o PID,NAME 2>/dev/null | grep -iE 'lspd|ksud' | head
for p in /proc/[0-9]*; do
  pid=${p#/proc/}
  c=$(tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null)
  case "$c" in
    *lspd*) echo "kill $pid ($c)"; kill -9 $pid 2>/dev/null;;
  esac
done
sleep 1
cp /data/local/tmp/daemon_fnoop_aligned.apk /data/adb/modules/zygisk_lsposed/daemon.apk
chmod 644 /data/adb/modules/zygisk_lsposed/daemon.apk
ls -l /data/adb/modules/zygisk_lsposed/daemon.apk
rm -f /data/adb/lspd/lock
rm -rf /data/adb/lspd/log
cd /data/adb/modules/zygisk_lsposed
nohup ./lspd > /data/local/tmp/lsp_fnoop.log 2>&1 &
sleep 10
echo '=== proc ==='
ps -A -o PID,NAME 2>/dev/null | grep -i lspd
echo '=== log ==='
tail -25 /data/local/tmp/lsp_fnoop.log 2>/dev/null
echo '=== dmesg ==='
dmesg | tail -20
echo '=== lspd dir ==='
ls -l /data/adb/lspd/ 2>/dev/null
echo DONE