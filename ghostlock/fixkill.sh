#!/system/bin/sh
LOG=/data/local/tmp/fixkill.out
exec > "$LOG" 2>&1
echo "=== start $(date) ==="
pkill -9 zn-daemon 2>/dev/null
pkill -9 zn-nsdaemon 2>/dev/null
pkill -9 zygiskd 2>/dev/null
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn_c.log 2>&1 &'
i=0
while [ $i -lt 30 ]; do
  i=$((i+1))
  if [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ]; then echo "zn ready ${i}s"; break; fi
  sleep 1
done
sleep 10
echo "zn=$(ps -A | grep -c '[z]n-daemon') lspd=$(pidof lspd) ss=$(pidof system_server)"
for p in $(pidof zygote64); do echo "kill zygote64 $p"; kill -9 "$p"; done
echo "killed, sleep 45"
sleep 45
echo "=== after ==="
sh /data/local/tmp/check.sh