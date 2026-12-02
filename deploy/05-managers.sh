#!/usr/bin/env bash
# deploy/05-managers.sh —— 安装两个管理器 APK（KernelSU-Next / Vector）
#
# 为什么要它：root 与注入不依赖管理器，但没有管理器用户在手机上看不到状态、也装不了模块。
# 幂等：设备上已装同名包就跳过；--force 强制重装。
# 管理器装不成不阻塞后续流程（run-all 只告警），可稍后手动 adb install -r。
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

FORCE=0
for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    -h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) die "未知参数: $arg" ;;
  esac
done

check_assets || exit 1
need_device

# 装之前先做两件 vivo 上的必要准备：
#   1) 关掉「应用安全验证」（否则 adb install 可能返回 INSTALL_FAILED_ABORTED: User rejected permissions）
#   2) 点亮屏幕（黑屏时安装器界面不出现，容易被当成卡住）
prep_device() {
  ash "settings put global verifier_verify_adb_installs 0" >/dev/null 2>&1 || true
  ash "input keyevent KEYCODE_WAKEUP" >/dev/null 2>&1 || true
  ash "wm dismiss-keyguard" >/dev/null 2>&1 || true
}

install_one() {
  local apk_name="$1" pkg="$2" label="$3"
  local apk="$ASSET_DIR/$apk_name"
  local cur i out rc
  cur="$(dev_version "$pkg")"
  if [ -n "$cur" ] && [ "$FORCE" != "1" ]; then
    printf '  = %-24s 已安装 %s（跳过；--force 可重装）\n' "$label" "$cur"
    return 0
  fi

  prep_device
  i=1
  while [ "$i" -le 3 ]; do
    say "  安装 $label（第 $i/3 次，$(wc -c < "$apk" | tr -d ' ') B）"
    out="$(a install -r -g "$(winpath "$apk")" 2>&1)"
    rc=$?
    printf '%s\n' "$out" | sed 's/^/    /'
    if [ "$rc" -eq 0 ] && printf '%s' "$out" | grep -q 'Success'; then
      say "  ✓ $label 安装成功（$(dev_version "$pkg")）"
      return 0
    fi
    case "$out" in
      *INSTALL_FAILED_VERSION_DOWNGRADE*)
        warn "设备上是更新版本，vivo 不允许直接降级"
        warn "要降级先：adb uninstall $pkg（会清掉管理器里的设置）"
        return 1
        ;;
      *INSTALL_FAILED_ABORTED*|*User\ rejected*)
        warn "被 vivo 安装拦截，点亮屏幕后重试"
        prep_device
        ;;
    esac
    i=$((i+1))
    sleep 4
  done
  return 1
}

hr
say "安装管理器（KernelSU-Next / Vector）"
say "资产：$ASSET_DIR"
ok=0
bad=0
if install_one ksu-manager.apk com.rifsxd.ksunext "KernelSU-Next 管理器"; then ok=$((ok+1)); else bad=$((bad+1)); fi
if install_one vector-manager.apk org.matrix.vector.manager "Vector 管理器"; then ok=$((ok+1)); else bad=$((bad+1)); fi

hr
say "管理器：就绪 $ok 个，失败 $bad 个"
if [ "$bad" -gt 0 ]; then
  warn "管理器安装失败不影响 root 与 Vector 注入；可稍后手动："
  warn "  adb install -r <包根>/assets/ksu-manager.apk"
  warn "  adb install -r <包根>/assets/vector-manager.apk"
  exit 1
fi
say "下一步：bash deploy/02-stage-a.sh"
exit 0