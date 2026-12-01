#!/system/bin/sh
# 段 A：打靶 → fixuts → KSU → zygiskd(daemon) → lspd → 等 system_server 稳定
# 注意：这里不重启 Shizuku server —— 打靶后 framework 正在崩溃，starter 会因 cmd package 缺失失败并把系统拖崩（02:11 那次整机重启的元凶）
LOG=/data/local/tmp/post_prod2.out
exec > "$LOG" 2>&1
cd /data/local/tmp || exit 9
echo "cwd=$(pwd)"
echo "=== POST-A start $(date) ==="
echo "enforce_before=$(getenforce)"
echo 0 > /proc/sys/kernel/kptr_restrict 2>/dev/null
echo "kptr_restrict=$(cat /proc/sys/kernel/kptr_restrict 2>/dev/null)"
echo "uname_before=$(uname -s)"

echo "--- [1] fixuts ---"
/data/local/tmp/absmod fixuts_dev.ko
echo "fixuts_rc=$?"
echo "uname_after=$(uname -s)"

echo "--- [2] KernelSU ---"
/data/local/tmp/absmod kernelsu_prod.ko allow_shell=1
echo "absmod_rc=$?"
grep kernelsu /proc/modules

echo "--- [3] zygiskd（必须 system_server 域；shell 域会被 zygote 域拒绝）---"
ZNCTL=/data/adb/ksu/bin/znctl
[ -x "$ZNCTL" ] && $ZNCTL exp_hook disable >/dev/null 2>&1
pkill -9 zygiskd 2>/dev/null
pkill -9 zn-daemon 2>/dev/null
pkill -9 zn-nsdaemon 2>/dev/null
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn_a.log 2>&1 &'
i=0
while [ $i -lt 30 ]; do
  i=$((i+1))
  if [ -f /data/adb/zygisksu/modules_info ] && [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ]; then
    echo "zygiskd ready after ${i}s"
    break
  fi
  sleep 1
done
echo "zn_procs=$(ps -A | grep -c '[z]n-daemon')"

echo "--- [4] 等框架稳定（60s；lspd 留到段 B 起，避免打靶后的崩溃期叠加）---"
echo "ss_before=$(pidof system_server)"
sleep 60
echo "ss_after=$(pidof system_server)"
echo "zygote64=$(pidof zygote64) zn=$(ps -A | grep -c '[z]n-daemon') lspd=$(pidof lspd)"
SS=$(pidof system_server)
if [ -n "$SS" ]; then
  echo "ss_libzygisk=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
  echo "ss_vector=$(grep -c vector /proc/$SS/maps 2>/dev/null)"
fi

if [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ]; then
  echo "READY_FOR_B=1  （点段 B：重启 zygote）"
else
  echo "READY_FOR_B=0  （zn-daemon 不在，重跑段 A）"
fi
echo "=== POST-A DONE $(date) ==="