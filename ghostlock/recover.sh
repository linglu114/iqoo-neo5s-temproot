#!/system/bin/sh
# 崩溃后修复：KSU 还在内存里，但 zn-daemon / lspd 死了（system_server 或 zygote 软重启后常见）。
# 只重建注入，【不重新打靶】。等价于段 A 的 [3] + [5] + [6] 步。
# 前提：本 boot 已经打过靶（/proc/modules 里有 kernelsu）、模块目录已装。
#
# 关键时序（踩过坑）：zn-nsdaemon 只在【zygote 重启并加载 libzygisk】之后才出现。
# 所以绝不能「先等 nsdaemon 再 kill zygote」—— 那样永远等不到，必须先把 injector 放出去
# （它内部 sleep 60 等新 zygote 稳定），再 kill zygote。
#
# ★ SELinux Enforcing 同步（2026-12-03）：本脚本由 `su -c` 启动，已经在 u:r:ksu:s0；
#   rules54 把 ksu 域标成 ksu_permissive，全局 Enforcing 下照样能读 /data/adb、被 zygote accept。
#   旧版无条件 `runcon u:r:system_server:s0` 起 zn-daemon —— Enforcing 下 system_server 域
#   既读不了 /data/adb，accept 也会被拒（logcat: denied { accept } scontext=system_server），
#   与段 A 修掉的那个 bug 同源。现在：有 su → 直接继承 ksu 域；拿不到 su 才回退 runcon。
LOG=/data/local/tmp/recover.out
exec > "$LOG" 2>&1
cd /data/local/tmp || exit 9
echo "=== RECOVER start $(date) ==="
echo "who=$(id -u) enforce=$(getenforce 2>/dev/null) ctx=$(cat /proc/self/attr/current 2>/dev/null)"

KSU=$(grep -c kernelsu /proc/modules 2>/dev/null)
echo "ksu=$KSU"
if [ "${KSU:-0}" -lt 1 ]; then
  echo "ABORT: KSU 未加载 —— 本 boot 还没打靶，请点「6. 段 A」"
  echo "=== RECOVER ABORT no_ksu ==="
  exit 2
fi
if [ ! -d /data/adb/modules/zygisksu ] || [ ! -d /data/adb/modules/zygisk_vector ]; then
  echo "ABORT: 模块目录不全（zygisksu / zygisk_vector）—— 请点「6. 段 A」（它会自动装模块）"
  echo "=== RECOVER ABORT no_modules ==="
  exit 3
fi

# ---- 1) 清旧实例 ----
# lspd 是 app_process --nice-name=lspd，/proc/<pid>/comm 是 main，所以 pkill lspd 永远杀不到，必须 pidof + kill
for p in $(pidof lspd 2>/dev/null); do kill -9 "$p" 2>/dev/null && echo "killed lspd $p"; done
for n in zygiskd zn-daemon zn-nsdaemon; do
  for p in $(pidof "$n" 2>/dev/null); do kill -9 "$p" 2>/dev/null && echo "killed $n $p"; done
done
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
# Zygisk Next bootloop 自保护：注入失败会写 .abort_msg 并建 disable，之后 post-fs-data.sh 拒绝启动
rm -f /data/adb/modules/zygisksu/disable /data/adb/zygisksu/.abort_msg
sleep 2

# ---- 2) zn-daemon（Enforcing 下必须留在 ksu 域；见文件头注释）----
ZNCTL=/data/adb/ksu/bin/znctl
[ -x "$ZNCTL" ] && $ZNCTL exp_hook disable >/dev/null 2>&1
# hma_oss_zygisk 在 specialize 阶段 abort '!(fd != -1)' → zygote64 崩溃循环（实测 2026-12-03）
[ -d /data/adb/modules/hma_oss_zygisk ] && touch /data/adb/modules/hma_oss_zygisk/disable
if su -c true >/dev/null 2>&1; then
  echo "zn_via=ksu_domain"
  setsid /system/bin/sh -c 'cd /data/adb/modules/zygisksu && exec sh ./post-fs-data.sh' >/data/local/tmp/zn_r.log 2>&1 < /dev/null &
else
  echo "zn_via=runcon_system_server"
  runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisksu && exec sh ./post-fs-data.sh' >/data/local/tmp/zn_r.log 2>&1 < /dev/null &
fi
i=0
while [ $i -lt 30 ]; do
  i=$((i+1))
  if [ -f /data/adb/zygisksu/modules_info ] && [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ]; then
    echo "zygiskd ready after ${i}s"; break
  fi
  sleep 1
done
ZN=$(ps -A | grep -c '[z]n-daemon')
echo "zn_procs=$ZN"
if [ "$ZN" -lt 1 ]; then
  echo "ABORT: zn-daemon 没起来（看 /data/local/tmp/zn_r.log）"
  echo "=== RECOVER ABORT no_daemon ==="
  exit 4
fi
ZN1=$(pidof zn-daemon | awk '{print $1}')
[ -n "$ZN1" ] && echo "zn_ctx=$(cat /proc/$ZN1/attr/current 2>/dev/null)"

# ---- 3) 先放 injector（setsid 脱离；它内部 sleep 60 等新 zygote 的 nsdaemon）----
setsid /system/bin/sh /data/local/tmp/injector.sh > /data/local/tmp/injector.out 2>&1 &
echo "injector_started=$! $(date)"

# ---- 4) kill zygote64（本进程也会被杀，App 会退出，属正常）----
ZYS=$(pidof zygote64)
echo "killing zygote64=[$ZYS]"
for p in $ZYS; do kill -9 "$p" 2>/dev/null && echo "killed $p"; done
echo "=== RECOVER DONE $(date) ==="
