#!/system/bin/sh
# 延迟注入器 v3（2026-12-02 夜间定型，已实测 INJECT_OK）
#
# ★ 必须由 shell 域启动（deploy 的 adb shell / App 的 Shizuku UserService），用 setsid 脱离会话。
#   两个硬约束（都是踩出来的）：
#   1) kill zygote64 时 libprocessgroup 会清理 root(uid 0) 与 app(uid 1000x) 的 cgroup，
#      只有 shell(uid 2000) 的 cgroup 不受影响。所以本脚本必须活在 shell 域。
#   2) shell 域读不了 /data/adb（0700 root），所以所有 root 操作必须走 su -c
#      （KSU 的 allow_shell=1 让 uid 2000 免授权拿 root）。
#
# 职责：kill zygote64 → 等 zn-nsdaemon → 起 lspd → 等 specialize → 落盘自检
exec 2>&1
echo "=== injector start $(date) ==="
echo "cwd=$(pwd)"
echo "who=$(id)"

TMP_OUT=/data/local/tmp/inject_result.txt
APPDIR=/sdcard/Android/data/com.ne5s.toolbox/files
APP_OUT=$APPDIR/inject_result.txt

publish() {
  cp "$1" "$TMP_OUT" 2>/dev/null
  if [ -d "$APPDIR" ]; then cp "$1" "$APP_OUT" 2>/dev/null; fi
}

ROOT=0
[ "$(id -u)" = "0" ] && ROOT=1
echo "root_direct=$ROOT"

# 统一执行口：root 域直接跑，shell 域走 su -c
run_root() {
  if [ "$ROOT" = "1" ]; then
    /system/bin/sh -c "$1"
  else
    su -c "$1"
  fi
}

# ---- [0] zygiskd 进 ksu 域（Enforcing 下 system_server 域会被拒 accept）----
# 段 A 的 post.sh 跑在 kernel 域，那里 `su -c true` 失败（实测 zygiskd_via=runcon_system_server），
# 所以 ksu 域只能在这里（shell 域，su 可用）补回来。ksu 域被 rules54 标成 permissive，Enforcing 下仍放行。
SU_OK=0
su -c true >/dev/null 2>&1 && SU_OK=1
echo "su_ok=$SU_OK"
if [ "$SU_OK" = "1" ]; then
  ZN=$(pidof zn-daemon)
  ZNCTX=
  [ -n "$ZN" ] && ZNCTX=$(su -c "cat /proc/$ZN/attr/current 2>/dev/null" | tr -d '\r')
  echo "zn_before=[$ZN] domain=$ZNCTX"
  case "$ZNCTX" in
    *:ksu:*) echo "zn_already_ksu=1" ;;
    *)
      echo "restarting zn-daemon into ksu domain"
      su -c 'for p in $(pidof zn-daemon); do kill -9 $p; done; rm -f /data/adb/zygisksu/modules_info; cd /data/adb/modules/zygisksu && setsid sh ./post-fs-data.sh >/data/local/tmp/zn_a.log 2>&1 < /dev/null'
      sleep 4
      ZN=$(pidof zn-daemon)
      if [ -n "$ZN" ]; then
        ZNCTX2=$(su -c "cat /proc/$ZN/attr/current 2>/dev/null" | tr -d '\r')
        echo "zn_after=[$ZN] domain=$ZNCTX2"
      else
        echo "ABORT: zn-daemon 重启后没起来（看 /data/local/tmp/zn_a.log）"
        exit 3
      fi
      ;;
  esac
fi

echo "--- [1] kill zygote64 ---"
echo "before zygote64=[$(pidof zygote64)]"
run_root 'for p in $(pidof zygote64); do kill -9 $p; done'
sleep 5

echo "--- [2] 等 zn-nsdaemon（zygote 重启后由 zn-daemon 拉起）---"
i=0
NSN=0
while [ $i -lt 60 ]; do
  i=$((i+1))
  NSN=$(ps -A | grep -c '[z]n-nsdaemon')
  if [ "$NSN" -ge 1 ]; then
    echo "nsdaemon ready after ${i}s (n=$NSN)"
    break
  fi
  sleep 1
done
echo "nsdaemon_n=$(ps -A | grep -c '[z]n-nsdaemon') zn=$(pidof zn-daemon)"
if [ "$NSN" -lt 1 ]; then
  echo "ABORT: nsdaemon 60s 内没起来 —— zn-daemon 没活过 kill zygote（回段 A 看 zn_daemon_ppid）"
  { echo "abort=nsdaemon_not_ready"; echo "ts=$(date)"; echo "zn=$(pidof zn-daemon)"; } > /data/local/tmp/.inj_abort 2>/dev/null
  publish /data/local/tmp/.inj_abort
  rm -f /data/local/tmp/.inj_abort
  exit 2
fi

echo "--- [3] 起 lspd（su -c + system_server 域 + 绝对路径）---"
# 必须先清旧实例：两个 lspd 抢 dex2oat 的 LocalServerSocket -> Address already in use
# -> Dex2oat wrapper daemon crashed -> 管理器显示「Dex 优化器包装 已崩溃」。
# 不能 pkill -9 lspd：lspd 的 /proc/pid/comm 是 main（--nice-name 只改 argv 显示名）。
OLDPID=$(pidof lspd)
if [ -n "$OLDPID" ]; then
  echo "  kill old lspd [$OLDPID]"
  run_root 'for p in $(pidof lspd); do kill -9 $p; done'
  sleep 2
fi
# ★ Enforcing 版：lspd 必须跑在 su 拿到的 ksu 域（rules54 标成 permissive），注入动作与文件访问全放行；
#   实测（2026-12-03）：按 getenforce 选分支是错的 —— 打靶窗口里 getenforce 一直是 Permissive，
#   于是 lspd/zygiskd 都留在 system_server 域，翻回 Enforcing 后立刻被拒。判据改为「su 能不能用」。
#   注入后 Vector 代码在 system_server 域里执行，靠 rules54.c 里补的 execmem 规则。
if su -c true >/dev/null 2>&1; then
  # 重定向必须写在 su 的字符串里：写在外面会由 shell(2000) 打开 root 文件 -> Permission denied（实测 04:17）
  su -c "setsid /system/bin/sh -c 'cd /data/adb/modules/zygisk_vector && exec /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3' >>/data/local/tmp/lspd_start.log 2>&1" &
  echo "lspd_via=su_ksu"
else
  run_root "runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisk_vector && exec /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3' >/data/local/tmp/lspd_start.log 2>&1 &"
  echo "lspd_via=runcon_system_server"
fi
sleep 3
echo "lspd_after_start=$(pidof lspd)"

i=0
OK=0
SS=
SO=0
LZ=0
while [ $i -lt 50 ]; do
  i=$((i+1))
  sleep 2
  SS=$(pidof system_server | tr ' ' '\n' | tail -1)
  if [ -z "$SS" ]; then echo "  t=$((i*2))s ss=gone"; continue; fi
  SO=$(run_root "grep -c 'zygisk_vector/zygisk' /proc/$SS/maps 2>/dev/null" | tr -d '\r')
  LZ=$(run_root "grep -c libzygisk /proc/$SS/maps 2>/dev/null" | tr -d '\r')
  if [ "${SO:-0}" -ge 3 ]; then
    echo "INJECT_OK ss=$SS so=$SO libz=$LZ after $((i*2))s"
    OK=1
    break
  fi
  echo "  t=$((i*2))s ss=$SS so=${SO:-0} libz=${LZ:-0} lspd=$(pidof lspd)"
done
if [ "$OK" -eq 0 ]; then
  echo "INJECT_FAIL ss=$SS so=${SO:-0} libz=${LZ:-0}"
fi

echo "--- [4] 自检落盘 ---"
sleep 3
run_root 'sh /data/local/tmp/chk3.sh' > /data/local/tmp/.inj_self 2>&1
RC=$?
if [ "$RC" -ne 0 ] || [ ! -s /data/local/tmp/.inj_self ]; then
  echo "  自检失败（rc=$RC），重试一次"
  run_root 'sh /data/local/tmp/chk3.sh' > /data/local/tmp/.inj_self 2>&1
  RC=$?
fi
publish /data/local/tmp/.inj_self
rm -f /data/local/tmp/.inj_self
echo "selfcheck_rc=$RC tmp_out=$TMP_OUT bytes=$(wc -c < "$TMP_OUT" 2>/dev/null)"

echo "--- [5] 恢复 Enforcing（关窗铁律：必须排在所有 root 动作之后）---"
CUR_ENF=$(getenforce 2>/dev/null)
echo "enforce_before_restore=$CUR_ENF"
if [ "$CUR_ENF" = "Permissive" ]; then
  run_root 'setenforce 1'
  echo "setenforce_rc=$? enforce_after=$(getenforce 2>/dev/null)"
fi
echo "--- [6] Enforcing 下复检 ---"
run_root 'sh /data/local/tmp/chk3.sh' > /data/local/tmp/.inj_enf 2>&1
publish /data/local/tmp/.inj_enf
rm -f /data/local/tmp/.inj_enf
echo "enf_selfcheck_rc=$?"

echo "=== injector done $(date) ==="
