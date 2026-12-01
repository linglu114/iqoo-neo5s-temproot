#!/system/bin/sh
# 段 A：打靶 → fixuts → KSU → zygiskd(daemon) → 等 nsdaemon 就绪 → setsid 延迟注入器 → kill zygote64
# 关键顺序（docs/07 §4.6）：
#   1) zygote 重启后的【第一次】fork（system_server 自己）时 zn-nsdaemon 还没就绪，specialize 被静默跳过
#   2) 必须等 nsdaemon 起来，再由 lspd 注册 serial 顶掉 system_server → ss 二次重启 → 这次 specialize 成功
#   3) kill zygote 会杀掉本 App，所以 sleep 60 + 起 lspd 放在 setsid 的 injector.sh 里继续跑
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

echo "--- [3] zygiskd（必须 system_server 域；shell 域会被 zygote 域拒绝 accept）---"
ZNCTL=/data/adb/ksu/bin/znctl
[ -x "$ZNCTL" ] && $ZNCTL exp_hook disable >/dev/null 2>&1
pkill -9 zygiskd 2>/dev/null
pkill -9 zn-daemon 2>/dev/null
pkill -9 zn-nsdaemon 2>/dev/null
rm -f /data/adb/zygisksu/znctx /data/adb/zygisksu/modules_info
# setsid 必须：否则 daemon 与调用者同进程组，zygote 重启/崩溃清理时会把它一起杀掉
runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisksu && exec sh ./post-fs-data.sh' > /data/local/tmp/zn_a.log 2>&1 < /dev/null &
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

echo "--- [4] 等 zn-nsdaemon 就绪（specialize 的前提）---"
i=0
NSN=0
while [ $i -lt 90 ]; do
  i=$((i+1))
  NSN=$(ps -A | grep -c '[z]n-nsdaemon')
  if [ "$NSN" -ge 1 ]; then
    echo "nsdaemon ready after ${i}s (n=$NSN)"
    break
  fi
  sleep 1
done
echo "nsdaemon_n=$(ps -A | grep -c '[z]n-nsdaemon')"

echo "--- [5] 起延迟注入器（setsid，脱离本进程；kill zygote 后继续）---"
setsid sh /data/local/tmp/injector.sh > /data/local/tmp/injector.out 2>&1 &
echo "injector_started=$! $(date)"

echo "--- [6] kill zygote64（本 App 会退出，属正常）---"
ZYS=$(pidof zygote64)
echo "killing zygote64=[$ZYS]"
for p in $ZYS; do kill -9 "$p" 2>/dev/null && echo "killed $p"; done

echo "=== POST-A DONE $(date)（App 已退出，注入器继续跑）==="
