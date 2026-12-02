#!/system/bin/sh
# 段 B：自检 —— 只读，不改任何状态
exec 2>&1
echo "=== chk3 $(date) ==="
echo "who=$(id)"
echo "su_id=$(su -c id 2>&1)"
echo "enforce=$(getenforce)"
echo "uname=$(uname -s)"
echo "kptr=$(cat /proc/sys/kernel/kptr_restrict 2>/dev/null)"
echo "kernelsu=$(grep -c kernelsu /proc/modules 2>/dev/null)"
SS=$(ps -A -o PID,NAME | awk '$2=="system_server"{print $1}' | tail -1)
ZY=$(ps -A -o PID,NAME | awk '$2=="zygote64"{print $1}' | tail -1)
LS=$(ps -A -o PID,NAME | awk '$2=="lspd"{print $1}' | tail -1)
ZN=$(ps -A | grep -c '[z]n-daemon')
NSN=$(ps -A | grep -c '[z]n-nsdaemon')
echo "ss=$SS zygote64=$ZY lspd=$LS zn=$ZN nsdaemon=$NSN"
if [ -n "$SS" ]; then
  echo "ss_so=$(grep -c 'zygisk_vector/zygisk' /proc/$SS/maps 2>/dev/null)"
  echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
fi
if [ -n "$ZY" ]; then
  echo "zy_so=$(grep -c 'zygisk_vector/zygisk' /proc/$ZY/maps 2>/dev/null)"
  echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
fi
echo "--- injector.out ---"
tail -20 /data/local/tmp/injector.out 2>/dev/null
echo "--- cli status ---"
/data/adb/lspd/cli status 2>&1
echo "--- VectorZygiskBridge ---"
logcat -d -t 3000 2>/dev/null | grep VectorZygiskBridge | tail -5
echo "=== chk3 done ==="
