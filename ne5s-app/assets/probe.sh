#!/system/bin/sh
# 只读探测：KSU / 模块 / Vector 注入状态。
# 必须用 root 跑（/data/adb 是 0700，别人读不了）；非 root 时也能跑，只是相关行会是空。
echo "who=$(id -u)"
echo "enforce=$(getenforce 2>/dev/null)"
echo "ksu=$(grep -c kernelsu /proc/modules 2>/dev/null)"
echo "mods=$(ls /data/adb/modules 2>/dev/null | tr '\n' ',')"
SS=$(pidof system_server 2>/dev/null)
echo "ss=$SS"
if [ -n "$SS" ] && [ -r "/proc/$SS/maps" ]; then
  echo "ss_so=$(grep -c 'zygisk_vector/zygisk' /proc/$SS/maps 2>/dev/null)"
  echo "ss_libz=$(grep -c 'libzygisk' /proc/$SS/maps 2>/dev/null)"
else
  echo "ss_so="
  echo "ss_libz="
fi
echo "zy=$(pidof zygote64 2>/dev/null)"
echo "lspd=$(pidof lspd 2>/dev/null)"
echo "zn=$(ps -A 2>/dev/null | grep -c '[z]n-daemon')"
echo "nsdaemon=$(ps -A 2>/dev/null | grep -c '[z]n-nsdaemon')"
echo "boot=$(cat /proc/sys/kernel/random/boot_id 2>/dev/null)"
