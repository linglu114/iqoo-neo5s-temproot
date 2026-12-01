#!/system/bin/sh
LOG=/data/local/tmp/who.out
exec > "$LOG" 2>&1
echo "=== daemon death watch $(date) ==="
D=$(pidof zn-daemon); ZY=$(pidof zygote64)
echo "daemon=$D zygote64=$ZY"
echo "daemon_ppid=$(grep PPid /proc/$D/status 2>/dev/null | tr -d '\t')"
echo "nsdaemons: $(ps -A | grep nsdaemon | awk '{print $2" "$NF}' | tr '\n' ' ')"
echo "--- all zygote64 ---"
ps -A -o PID,PPID,NAME 2>/dev/null | grep zygote64
echo "--- kill only main zygote64=$ZY ---"
kill -9 "$ZY"
for i in $(seq 1 12); do
  sleep 1
  d=$(ps -A | grep -c '[z]n-daemon')
  z=$(pidof zygote64)
  echo "t+${i}s: daemon=$d zygote64=$z"
done
echo "--- restart daemon immediately ---"
pkill -9 -f zn-daemon 2>/dev/null
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn5.log 2>&1 &' >/dev/null 2>&1
for i in $(seq 1 10); do sleep 2; [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ] && break; done
echo "daemon_now=$(pidof zn-daemon) magic=[$(cat /data/adb/zygisksu/.magic)]"
sleep 20
echo "--- status ---"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|modules64"
ZY2=$(pidof zygote64)
echo "zy=$ZY2 zy_libz=$(grep -c libzygisk /proc/$ZY2/maps 2>/dev/null)"
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 6
P=$(pidof com.android.settings)
echo "settings=$P libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
SS=$(pidof system_server)
echo "ss=$SS ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "=== done ==="
