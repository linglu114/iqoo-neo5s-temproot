#!/usr/bin/env bash
# deploy/00-probe.sh —— 只读探测：不改设备任何东西。
# 输出 key=value，方便 agent 直接解析判断下一步。
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

need_device
hr
say "设备"
echo "serial=$(a get-serialno | tr -d '\r')"
echo "model=$(ash getprop ro.product.model | tr -d '\r')"
echo "device=$(ash getprop ro.product.device | tr -d '\r')"
echo "build=$(ash getprop ro.build.display.id | tr -d '\r')"
echo "release=$(ash getprop ro.build.version.release | tr -d '\r')"
echo "sdk=$(ash getprop ro.build.version.sdk | tr -d '\r')"
echo "kernel=$(ash uname -r | tr -d '\r')"
echo "boot_id=$(ash cat /proc/sys/kernel/random/boot_id | tr -d '\r')"

hr
say "安全状态（决定能不能走这条路）"
echo "flash_locked=$(ash getprop ro.boot.flash.locked | tr -d '\r')"
echo "securebootkeyver=$(ash getprop ro.boot.securebootkeyver | tr -d '\r')"
echo "rpmb_status=$(ash getprop ro.boot.rpmb_status | tr -d '\r')"
echo "selinux=$(ash getenforce 2>/dev/null | tr -d '\r')"
echo "kptr_restrict=$(ash cat /proc/sys/kernel/kptr_restrict 2>/dev/null | tr -d '\r')"
echo "perf_event_paranoid=$(ash cat /proc/sys/kernel/perf_event_paranoid 2>/dev/null | tr -d '\r')"

hr
say "root / KernelSU"
echo "whoami_uid=$(ash id -u | tr -d '\r')"
echo "su_uid=$(asu 'id -u' 2>/dev/null | tr -d '\r')"
KSU_N=$(ash 'grep -c "^kernelsu " /proc/modules 2>/dev/null' | tr -d '\r')
echo "ksu_loaded=${KSU_N:-0}"
ash 'grep "^kernelsu " /proc/modules 2>/dev/null' | tr -d '\r' | sed 's/^/ksu_module=/'
echo "modules=$(ash 'ls /data/adb/modules 2>/dev/null' | tr -d '\r' | tr '\n' ',' | sed 's/,$//')"
echo "modules_update=$(ash 'ls /data/adb/modules_update 2>/dev/null' | tr -d '\r' | tr '\n' ',' | sed 's/,$//')"

hr
say "Shizuku（只有 App 方案才需要）"
echo "shizuku_pkg=$(ash pm path moe.shizuku.privileged.api 2>/dev/null | head -1 | tr -d '\r')"
echo "shizuku_server_pid=$(dev_pid_of shizuku_server)"

hr
say "设备端资产（$DEV_TMP）"
for n in $(asset_names); do
  sz=$(ash "stat -c %s $DEV_TMP/$n 2>/dev/null" | tr -d '\r')
  echo "dev_$n=${sz:-MISSING}"
done

hr
say "本 boot 是否已经打过靶（一次开机一枪）"
if [ "${KSU_N:-0}" -gt 0 ]; then
  echo "boot_shot=yes   # KSU 已在内存；要重来请整机重启"
else
  echo "boot_shot=no"
fi
hr
