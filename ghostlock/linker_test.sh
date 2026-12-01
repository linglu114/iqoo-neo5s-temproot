#!/system/bin/sh
Z=/data/adb/ksu/bin/znctl
echo "=== before ==="
$Z status | grep -E "linker|hook_mode|memory_type|zygote_states"

echo "=== set linker=builtin, hook=disable ==="
$Z linker builtin
$Z exp_hook disable
$Z status | grep -E "linker|hook_mode|memory_type"

echo "=== restart daemon (system_server domain) ==="
pkill -9 -f zn-daemon 2>/dev/null
pkill -9 -f zn-nsdaemon 2>/dev/null
sleep 2
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn_restart.log 2>&1 &'
i=0
while [ $i -lt 30 ]; do
  if [ -f /data/adb/zygisksu/modules_info ] && [ -n "$(pidof zn-daemon)" ]; then
    echo "daemon ready after ${i}s"; break
  fi
  i=$((i+1)); sleep 1
done
ps -A -o PID,PPID,NAME,LABEL | grep zn-

echo "=== kill zygote64 ==="
ZYS=$(pidof zygote64)
echo "zygote64=[$ZYS]"
for p in $ZYS; do kill -9 "$p" 2>/dev/null && echo "killed $p"; done
sleep 50

echo "=== after ==="
$Z status | grep -E "linker|hook_mode|zygote_states|zygote_state_0|zygote_state_1"
ZY=$(pidof zygote64)
SS=$(pidof system_server)
echo "zygote64=$ZY ss=$SS"
[ -n "$ZY" ] && echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps)"
[ -n "$SS" ] && echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps) ss_vec=$(grep -c vector /proc/$SS/maps)"

echo "=== launch settings ==="
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 10
SP=$(pidof com.android.settings)
echo "settings_pid=$SP"
[ -n "$SP" ] && echo "settings_libz=$(grep -c libzygisk /proc/$SP/maps) settings_vec=$(grep -c vector /proc/$SP/maps)"
echo "=== DONE ==="
