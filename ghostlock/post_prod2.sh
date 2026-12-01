#!/system/bin/sh
# 段 A：打靶 → fixuts → KSU → zygiskd(daemon) → 等 nsdaemon 就绪 → setsid 延迟注入器 → kill zygote64
# 关键顺序（docs/07 §4.6）：
#   1) zygote 重启后的【第一次】fork（system_server 自己）时 zn-nsdaemon 还没就绪，specialize 被静默跳过
#   2) 必须等 nsdaemon 起来，再由 lspd 注册 serial 顶掉 system_server → ss 二次重启 → 这次 specialize 成功
#   3) kill zygote 会杀掉本 App，所以 sleep 60 + 起 lspd 放在 setsid 的 injector.sh 里继续跑
# ★ 启动标记（2026-12-02 加固）：pr 打印 [DONE] 后 exec 本脚本，历史上出现过
#   「post_prod2.out 完全不存在」的卡死。以下三行让我们事后两分法定位：
#     marker 在 / out 在   -> 脚本启动且重定向成功
#     marker 在 / out 不在 -> exec 重定向失败（SELinux 域或文件系统问题）
#     marker 不在          -> 脚本压根没被 pr 启动（post 交接失败）
MARK=/data/local/tmp/post_started
LOG=/data/local/tmp/post_prod2.out
: > "$MARK" 2>/dev/null
: > "$LOG" 2>/dev/null
exec > "$LOG" 2>&1
cd /data/local/tmp || exit 9
echo "cwd=$(pwd)"
echo "=== POST-A start $(date) ==="
echo "marker=$MARK log=$LOG who=$(id -u) ctx=$(cat /proc/self/attr/current 2>/dev/null)"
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

# ---- [2.5] 首次部署：ksud + 三个模块（幂等；已装的自动跳过）----
# 为什么必须在 zygiskd 之前：zygiskd 读 /data/adb/modules/zygisksu/，lspd 读 /data/adb/modules/zygisk_vector/zygisk/*.so
# 为什么 ksud 要先跑一次：ksud 首次运行才会建 /data/adb/ksu/bin、解出 busybox/bootctl/resetprop
echo "--- [2.5] 首次部署：ksud + 模块（幂等）---"
if [ ! -x /data/adb/ksud ]; then
  mkdir -p /data/adb
  cp /data/local/tmp/ksud /data/adb/ksud
  chmod 755 /data/adb/ksud
  echo "ksud copied"
fi
/data/adb/ksud --version >/dev/null 2>&1
echo "ksud_bin=$(ls -l /data/adb/ksu/bin/ksud 2>/dev/null | awk '{print $NF}')"

install_mod() {
  mid="$1"
  mzip="$2"
  if [ -d "/data/adb/modules/$mid" ]; then
    echo "module $mid already installed, skip"
    return 0
  fi
  /data/adb/ksud module install "$mzip"
  echo "ksud module install $mid rc=$?"
  # ksud 只解压到 modules_update/<id>，KSU 的 post-fs-data 已经过了，必须手动合并
  if [ -d "/data/adb/modules_update/$mid" ]; then
    mkdir -p "/data/adb/modules/$mid"
    mv /data/adb/modules_update/$mid/* "/data/adb/modules/$mid/" 2>/dev/null
    mv /data/adb/modules_update/$mid/.[!.]* "/data/adb/modules/$mid/" 2>/dev/null
    rmdir "/data/adb/modules_update/$mid" 2>/dev/null
    echo "merged $mid -> /data/adb/modules/$mid"
  fi
  [ -d "/data/adb/modules/$mid" ] && echo "module $mid OK" || echo "module $mid FAILED"
}

# 顺序不能变：meta 元模块 -> zygisksu -> zygisk_vector
install_mod meta-overlayfs /data/local/tmp/meta-overlayfs.zip
install_mod zygisksu      /data/local/tmp/zygisknext.zip
install_mod zygisk_vector /data/local/tmp/v21.zip
echo "modules=[$(ls /data/adb/modules 2>/dev/null | tr '\n' ' ')]"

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

echo "--- [4] 等 zn-daemon 完全 detach（ppid=1）---"
# 为什么不能只看「zygiskd ready」：06:44 那次 daemon 刚起 2 秒就 kill zygote，
# 它还没 exec 完、还没被 init 收养，就被 libprocessgroup 按 uid 0 cgroup 连带杀掉。
# 实测：daemon 稳定后 ppid=1、cgroup 在 5:memory:/apps，能活过 kill zygote（nsdaemon 正常出现）。
# 也不要在这里等 nsdaemon —— 它只在 zygote 重启之后才由 daemon 拉起来，这里永远等不到。
i=0
ZN=
ZPP=
while [ $i -lt 40 ]; do
  i=$((i+1))
  ZN=$(pidof zn-daemon | tr ' ' '\n' | tail -1)
  if [ -n "$ZN" ]; then
    ZPP=$(awk '{print $4}' /proc/$ZN/stat 2>/dev/null)
    if [ "$ZPP" = "1" ]; then
      echo "zn-daemon detached after ${i}s (pid=$ZN ppid=1)"
      break
    fi
  fi
  sleep 1
done
echo "zn_daemon_pid=${ZN:-none} zn_daemon_ppid=${ZPP:-?}"

echo "READY_FOR_B=1"
echo "=== POST-A DONE $(date)（未 kill zygote；kill 与注入交给 shell 域的 injector.sh）==="
