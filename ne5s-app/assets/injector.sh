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

# ---- [0.0] 禁用会 abort zygote 的第三方 zygisk 模块（必须在 zn 重扫之前）----
# hma_oss_zygisk 在 specialize 阶段 abort '!(fd != -1)' → zygote64 崩溃循环（实测 2026-12-03 20:26）。
# disable 文件在 /data，重启后仍生效。
# ★ 判据不能写在 shell 域：[ -d /data/adb/modules/... ] 在 uid2000 下恒假（模块目录 0700 root），
#   实测 2026-12-03 20:32 / 20:43 两轮 hma 从没被禁过。整个判断必须塞进 su -c。
if [ "$SU_OK" = "1" ]; then
  su -c 'if [ -d /data/adb/modules/hma_oss_zygisk ]; then touch /data/adb/modules/hma_oss_zygisk/disable; fi; ls /data/adb/modules/hma_oss_zygisk/disable 2>/dev/null | wc -l' > /data/local/tmp/.hma 2>/dev/null
  HMA=$(tr -d '\r\n' < /data/local/tmp/.hma 2>/dev/null)
  echo "hma_disabled=${HMA:-0}"
fi

if [ "$SU_OK" = "1" ]; then
  ZN=$(pidof zn-daemon)
  ZNCTX=
  [ -n "$ZN" ] && ZNCTX=$(su -c "cat /proc/$ZN/attr/current 2>/dev/null" | tr -d '\r')
  echo "zn_before=[$ZN] domain=$ZNCTX"
  case "$ZNCTX" in
    *:ksu:*) echo "zn_already_ksu=1" ;;
    *)
      echo "restarting zn-daemon into ksu domain"
      # ★ Zygisk Next bootloop 自保护（实测 2026-12-03 23:36 PC 全流程踩中）：刚 kill -9 完立刻起的
      #   第一个实例会判定「上次注入失败」，自己重建 /data/adb/modules/zygisksu/disable 与
      #   /data/adb/zygisksu/.abort_msg 后静默退出；再起一次就能成功（recover.sh 对照实验结论）。
      #   所以必须重试 3 轮，不能只起一次。不再删 modules_info：recover 实验证明删它非必要且会扰动状态机。
      ZNDIS=$(su -c 'ls /data/adb/modules/zygisksu/disable 2>/dev/null | wc -l' | tr -d '\r\n')
      echo "zn_selfdisable=${ZNDIS:-0}"
      ZN=
      ZNTRY=0
      while [ $ZNTRY -lt 3 ]; do
        ZNTRY=$((ZNTRY+1))
        echo "zn_start_try=$ZNTRY"
        su -c 'for p in $(pidof zn-daemon); do kill -9 $p; done; /data/adb/modules/zygisksu/bin/zygiskd exit >/dev/null 2>&1; rm -f /data/adb/modules/zygisksu/disable /data/adb/zygisksu/.abort_msg'
        # 等旧实例彻底消失，否则新实例会撞上旧 socket 直接 abort
        j=0
        while [ $j -lt 10 ]; do
          j=$((j+1))
          [ -z "$(pidof zn-daemon)" ] && break
          sleep 1
        done
        su -c 'cd /data/adb/modules/zygisksu && setsid sh ./post-fs-data.sh >/data/local/tmp/zn_a.log 2>&1 < /dev/null'
        k=0
        while [ $k -lt 8 ]; do
          k=$((k+1))
          ZN=$(pidof zn-daemon)
          [ -n "$ZN" ] && break
          sleep 1
        done
        [ -n "$ZN" ] && break
        echo "zn_start_failed=$ZNTRY"
        sleep 2
      done
      if [ -n "$ZN" ]; then
        ZNCTX2=$(su -c "cat /proc/$ZN/attr/current 2>/dev/null" | tr -d '\r')
        echo "zn_after=[$ZN] domain=$ZNCTX2 try=$ZNTRY"
      else
        echo "ABORT: zn-daemon 重启 3 次仍未起来"
        echo "--- zn_a.log ---"
        su -c 'tail -6 /data/local/tmp/zn_a.log 2>/dev/null'
        echo "--- abort_msg ---"
        su -c 'cat /data/adb/zygisksu/.abort_msg 2>/dev/null'
        echo "--- disable count ---"
        su -c 'ls /data/adb/modules/zygisksu/disable 2>/dev/null | wc -l'
        exit 3
      fi
      # Zygisk Next 1.5.3 用抽象 socket @zn_zygote_<rand>，没有 /dev/socket/zygiskd
      i=0
      ZNSOCK=0
      while [ $i -lt 20 ]; do
        i=$((i+1))
        grep -aq 'zn_zygote_' /proc/net/unix 2>/dev/null && { echo "zn_socket_ready_after=${i}s"; ZNSOCK=1; break; }
        sleep 1
      done
      [ "$ZNSOCK" = "1" ] || echo "WARN: 20s 内没看到 zn abstract socket"
      ;;
  esac
fi

echo "--- [1] 先起 lspd（★ 必须在 system_server specialize 之前把 serial 服务占住）---"
# 踩坑记录（2026-12-03 20:1x）：原顺序是 kill zygote 之后再起 lspd，结果 system_server
# specialize 时 getService("serial") 拿不到（真 serial HAL 占着 / lspd 还没注册）→
# lspd 日志 "Failed to get system server binder via serial ... Aborting injection" →
# 管理器「系统框架 未注入 / SELinux 策略 未加载」。反过来先起 lspd（实测覆盖 HAL 成功，
# service list 显示 serial: [org.lsposed.lspd.service.ILSPSystemServerService]），
# 再 kill zygote64，新 system_server specialize 时就能拿到 Vector 的 IPC binder，
# 实测立刻变成「框架 2.1 / 系统框架 已注入 / SELinux 策略 已加载」。
OLDPID=$(pidof lspd)
if [ -n "$OLDPID" ]; then
  echo "  kill old lspd [$OLDPID]"
  run_root 'for p in $(pidof lspd); do kill -9 $p; done'
  sleep 2
fi
if su -c true >/dev/null 2>&1; then
  # ★ 三处踩坑（2026-12-03 20:5x 全部实测）：
  #   1) cwd 必须是模块目录：daemon 用相对路径 framework/lspd.dex 加载框架 dex，
  #      在 / 下启动会 ENOENT（E/VectorFileSystem "Failed to load framework dex"）。
  #   2) daemon 里 mount tmpfs /data/resource-cache 会泄漏到全局 ns（toybox unshare 不支持
  #      --propagation，mount --make-rprivate 也不支持）→ idmap2d 遍历 Permission denied →
  #      SIGABRT → system_server 崩溃循环。改用去掉 mount 的包装脚本，不再靠 umount 抢救。
  #   3) serial 竞争：lspd 必须先于 system_server specialize 注册 serial（[1.5] 校验）。
  # 重定向写在 su 字符串里：写在外面会由 shell(2000) 打开 root 文件 -> Permission denied（实测 04:17）
  su -c "setsid unshare -m /system/bin/sh /data/local/tmp/vector_daemon_nomount.sh --system-server-max-retry=3 >>/data/local/tmp/lspd_start.log 2>&1" &
  echo "lspd_via=su_ksu_nomount"
else
  run_root "runcon u:r:system_server:s0 setsid /system/bin/sh -c 'cd /data/adb/modules/zygisk_vector && exec /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3' >/data/local/tmp/lspd_start.log 2>&1 &"
  echo "lspd_via=runcon_system_server"
fi
sleep 3
echo "lspd_after_start=$(pidof lspd)"
# ★ daemon 里的 mount tmpfs /data/resource-cache 会传播到全局 ns（toybox unshare 不支持 --propagation，
# 上面的 make-rprivate 无效）→ idmap2d 遍历报 Permission denied → system_server 崩溃循环
# （实测 2026-12-03 20:37 连崩 3 次）。起完立刻 lazy 卸载，把真实目录恢复回来。
run_root 'umount -l /data/resource-cache 2>/dev/null'
echo "resource_cache_mounts=$(run_root 'mount | grep -c resource-cache')"

echo "--- [1.5] 等 serial 服务被 lspd 占住 ---"
i=0
SERIAL_OK=0
while [ $i -lt 25 ]; do
  i=$((i+1))
  SL=$(run_root 'service list 2>/dev/null' | grep -i 'serial:' | head -1 | tr -d '\r')
  case "$SL" in
    *lsp*) echo "serial_ready=$SL"; SERIAL_OK=1; break ;;
  esac
  sleep 1
done
if [ "$SERIAL_OK" != "1" ]; then
  echo "WARN: 25s 内 serial 未被 lspd 占住（last=[$SL]），继续尝试注入"
fi

echo "--- [2] kill zygote64 ---"
# 崩过一次时 zygote64 可能为空（实测 boot6 before zygote64=[]，kill 空操作）→ 先等它出现
i=0
while [ $i -lt 20 ] && [ -z "$(pidof zygote64)" ]; do
  i=$((i+1)); echo "  waiting zygote64... ${i}s"; sleep 1
done
echo "before zygote64=[$(pidof zygote64)]"
if [ -z "$(pidof zygote64)" ]; then echo "WARN: zygote64 20s 内未出现"; fi
run_root 'for p in $(pidof zygote64); do kill -9 $p; done'
sleep 5

echo "--- [3] 等 zn-nsdaemon（zygote 重启后由 zn-daemon 拉起）---"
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

echo "--- [4] lspd 已在 [1] 起好，确认存活 ---"
echo "lspd_now=$(pidof lspd)"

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

echo "--- [5] 自检落盘 ---"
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

echo "--- [6] 恢复 Enforcing（关窗铁律：必须排在所有 root 动作之后）---"
CUR_ENF=$(getenforce 2>/dev/null)
echo "enforce_before_restore=$CUR_ENF"
if [ "$CUR_ENF" = "Permissive" ]; then
  run_root 'setenforce 1'
  echo "setenforce_rc=$? enforce_after=$(getenforce 2>/dev/null)"
fi
echo "--- [7] Enforcing 下复检 ---"
run_root 'sh /data/local/tmp/chk3.sh' > /data/local/tmp/.inj_enf 2>&1
publish /data/local/tmp/.inj_enf
rm -f /data/local/tmp/.inj_enf
echo "enf_selfcheck_rc=$?"

echo "=== injector done $(date) ==="
