#!/system/bin/sh
# 段 C：自检 —— Vector 是否真的注入了 system_server（可反复跑，用于确认段 B 是否生效）
LOG=/data/local/tmp/chk3.out
exec > "$LOG" 2>&1
echo "=== CHK3 start $(date) ==="
echo "who=$(id)"
echo "enforce=$(getenforce)"
echo "uname=$(uname -s)"
echo "kptr=$(cat /proc/sys/kernel/kptr_restrict 2>/dev/null)"
echo "kernelsu=$(grep -c '^kernelsu' /proc/modules 2>/dev/null)"
SS=$(pidof system_server)
ZY=$(pidof zygote64)
ZYL=$(pidof zygote)
echo "ss=$SS zygote64=$ZY zygote32=$ZYL lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
if [ -n "$ZY" ]; then echo "libzygisk_in_zygote64=$(grep -c libzygisk /proc/$ZY/maps 2>&1)"; fi
if [ -n "$ZYL" ]; then echo "libzygisk_in_zygote32=$(grep -c libzygisk /proc/$ZYL/maps 2>&1)"; fi
if [ -n "$SS" ]; then
  echo "libzygisk_in_ss=$(grep -c libzygisk /proc/$SS/maps 2>&1)"
  echo "vector_in_ss=$(grep -c vector /proc/$SS/maps 2>&1)"
fi
echo "--- lspd cli ---"
/data/adb/lspd/cli status 2>&1 | head -8
echo "--- znctl dump-zn（手工注入路径下不可信，以 maps 为准）---"
/data/adb/ksu/bin/znctl dump-zn 2>&1 | head -14
echo "--- VectorZygiskBridge ---"
logcat -d 2>/dev/null | grep -i "VectorZygiskBridge" | tail -3
echo "--- modules dir ---"
ls /data/adb/modules 2>&1
echo "=== CHK3 DONE $(date) ==="
