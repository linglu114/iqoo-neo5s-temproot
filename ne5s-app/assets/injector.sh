#!/system/bin/sh
# 延迟注入器：由段 A 用 setsid 启动，负责 kill zygote 之后的「等 nsdaemon → 起 lspd → 验证 specialize」
# 末尾用 root 跑 chk3.sh，把自检结果落盘：
#   /data/local/tmp/inject_result.txt                       ← PC 端 deploy/03-stage-b.sh 读这份
#   /sdcard/Android/data/com.ne5s.toolbox/files/inject_result.txt  ← App 端「段 B」按钮读这份（目录存在才写）
# 这样同一份 injector 同时服务「PC 部署」和「App 部署」，不产生分叉。
exec 2>&1
echo "=== injector start $(date) ==="
echo "cwd=$(pwd)"
echo "who=$(id)"

TMP_OUT=/data/local/tmp/inject_result.txt
APPDIR=/sdcard/Android/data/com.ne5s.toolbox/files
APP_OUT=$APPDIR/inject_result.txt

# 双写：$1=内容来源文件（已写好的那份）
publish() {
  cp "$1" "$TMP_OUT" 2>/dev/null
  if [ -d "$APPDIR" ]; then cp "$1" "$APP_OUT" 2>/dev/null; fi
}

echo "--- 等 60s（新 zygote 的 nsdaemon 需要时间就绪）---"
sleep 60
echo "wake $(date)"

NSN=$(ps -A | grep -c '[z]n-nsdaemon')
echo "nsdaemon_n=$NSN"
if [ "$NSN" -lt 1 ]; then
  echo "ABORT: nsdaemon 不在，zygiskd 没起来（重跑段 A）"
  { echo "abort=nsdaemon_not_ready"; echo "ts=$(date)"; } > /data/local/tmp/.inj_abort 2>/dev/null
  publish /data/local/tmp/.inj_abort
  rm -f /data/local/tmp/.inj_abort
  exit 2
fi

echo "--- 起 lspd（system_server 域 / 绝对路径 / late-inject 关）---"
# 必须先清掉旧实例：两个 lspd 会抢 dex2oat 的 LocalServerSocket，
# 后起的那个报 IOException: Address already in use -> Dex2oat wrapper daemon crashed，
# 管理器首页就会显示「Dex 优化器包装 已崩溃 / 系统框架 未注入」。
# 注意：不能写 pkill -9 lspd —— lspd 的 comm 是 main（--nice-name 只改 argv/进程名显示，
# 不改 /proc/pid/comm），pkill 按 comm 匹配所以一个都杀不掉。必须用 pidof + kill。
OLDPID=$(pidof lspd)
if [ -n "$OLDPID" ]; then
  echo "  kill old lspd [$OLDPID]"
  for p in $OLDPID; do kill -9 "$p" 2>/dev/null; done
  sleep 3
fi
# setsid 必须：lspd 若与调用者同进程组，zygote 重启时的 processgroup 清理会把它一起带走
runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisk_vector && exec /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3' >/dev/null 2>&1 < /dev/null &
echo "lspd_launched=$(date)"

i=0
OK=0
SS=
SO=0
LZ=0
while [ $i -lt 45 ]; do
  i=$((i+1))
  sleep 2
  SS=$(ps -A -o PID,NAME | awk '$2=="system_server"{print $1}' | tail -1)
  [ -z "$SS" ] && { echo "  t=$((i*2))s ss=gone"; continue; }
  SO=$(grep -c 'zygisk_vector/zygisk' /proc/$SS/maps 2>/dev/null)
  LZ=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)
  if [ "${SO:-0}" -ge 3 ]; then
    echo "INJECT_OK ss=$SS so=$SO libz=$LZ after $((i*2))s"
    OK=1
    break
  fi
  echo "  t=$((i*2))s ss=$SS so=${SO:-0} libz=${LZ:-0}"
done
if [ "$OK" -eq 0 ]; then
  echo "INJECT_FAIL ss=$SS so=${SO:-0} libz=${LZ:-0}"
fi

# ---- 关键：做自检并落盘（PC 与 App 都能读）----
# 注意：injector 由 GhostLock 的 KID 拉起，落在 u:r:kernel:s0 且已经是 uid=0。
# 那个域里**没有 su**（/system/bin/su 只活在 shell 域的 mount namespace），
# 所以这里绝不能 su -c —— 直接 sh 就行；su 只作兜底（本轮实测 su 会 127 写坏结果）。
echo "--- 自检（跑 chk3，结果落盘）---"
sleep 3
sh /data/local/tmp/chk3.sh > /data/local/tmp/.inj_self 2>&1
RC=$?
if [ "$RC" -ne 0 ] || [ ! -s /data/local/tmp/.inj_self ]; then
  echo "  sh 直接跑失败（rc=$RC），试 su 兜底"
  su -c "sh /data/local/tmp/chk3.sh" > /data/local/tmp/.inj_self 2>&1
  RC=$?
fi
publish /data/local/tmp/.inj_self
rm -f /data/local/tmp/.inj_self
echo "selfcheck_rc=$RC tmp_out=$TMP_OUT bytes=$(wc -c < "$TMP_OUT" 2>/dev/null)"

echo "=== injector done $(date) ==="
