#!/usr/bin/env bash
# deploy/lib.sh —— 公共配置与函数（PC 端 bash + adb）
#
# 被 deploy/*.sh source。所有设备路径都在 MSYS_NO_PATHCONV=1 下传递，
# 否则 Git-Bash/MSYS 会把 /data/local/tmp 改写成 Windows 路径。
set -uo pipefail

# ---- 路径 ----
DEPLOY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$DEPLOY_DIR/.." && pwd)"
if [ -z "${ASSET_DIR:-}" ]; then
  # 两种布局：release 包内资产在 <root>/assets，仓库里在 ne5s-app/assets
  if [ -d "$ROOT_DIR/assets" ]; then
    ASSET_DIR="$ROOT_DIR/assets"
  else
    ASSET_DIR="$ROOT_DIR/ne5s-app/assets"
  fi
fi
WORK_DIR="${WORK_DIR:-$DEPLOY_DIR/.work}"   # 本地临时产物（ips.txt / 日志），已 gitignore

# ---- 设备 ----
ADB="${ADB:-adb}"
SERIAL="${SERIAL:-}"
DEV_TMP="${DEV_TMP:-/data/local/tmp}"

export MSYS_NO_PATHCONV=1

# ---- 资产清单：名字|可执行|说明 ----
ASSETS="perfips|1|perf_event_open 采样器（求 KASLR slide）
pr|1|GhostLock 打靶程序（CVE-2026-43499）
absmod|1|内核模块加载器（绕过 vermagic/symver 校验）
kernelsu_prod.ko|0|KernelSU-Next v3.4.2 生产版模块
fixuts_dev.ko|0|修复 GhostLock 写坏的 uts.sysname（best-effort）
post.sh|0|段 A 打靶后的回调脚本
injector.sh|0|延迟注入器（等 nsdaemon → 起 lspd）
vector_daemon_nomount.sh|0|Vector daemon 启动包装（不 mount tmpfs、先 cd 模块目录）
chk3.sh|0|只读自检（maps 判据）
ctrl.txt|0|KASLR 正对照符号表（addr width name）
ksud|1|KernelSU 用户态（首次部署：ksud module install）
meta-overlayfs.zip|0|元模块 OverlayFS 1.3.1（首次部署）
zygisknext.zip|0|Zygisk Next 1.5.3（首次部署）
v21.zip|0|Vector v2.1，daemon.apk 已换 patched 版（首次部署）
ksu-manager.apk|0|KernelSU-Next 管理器 APK（装到手机上，不推 /data/local/tmp）
vector-manager.apk|0|Vector 管理器 APK（装到手机上，不推 /data/local/tmp）"

# 只在本机用于 adb install 的资产：不往设备 /data/local/tmp 推
LOCAL_ASSETS="ksu-manager.apk vector-manager.apk"
is_local_asset() {
  case " $LOCAL_ASSETS " in *" $1 "*) return 0 ;; *) return 1 ;; esac
}

# ---- 输出 ----
ts()  { date '+%H:%M:%S'; }
say() { printf '[%s] %s\n' "$(ts)" "$*"; }
warn(){ printf '[%s] WARN  %s\n' "$(ts)" "$*" >&2; }
die() { printf '[%s] FATAL %s\n' "$(ts)" "$*" >&2; exit 1; }
hr()  { printf '%s\n' "------------------------------------------------------------"; }

# winpath <path>：adb 是 Windows 原生程序，不认 MSYS 的 /d/... 形式；
# 有 cygpath 就转成 D:/...，没有（Linux）原样返回。
winpath() {
  local p="$1"
  if command -v cygpath >/dev/null 2>&1; then
    cygpath -w "$p"
  elif printf '%s' "$p" | grep -qE '^/[A-Za-z]/'; then
    # 没有 cygpath 时手动转：/d/Data/x -> d:/Data/x（adb 认 d:/ 也认 D:/）
    printf '%s' "$p" | sed -E 's|^/([A-Za-z])/|\1:/|'
  else
    printf '%s' "$p"
  fi
}

# ---- adb 封装 ----
a() {
  if [ -n "$SERIAL" ]; then "$ADB" -s "$SERIAL" "$@"; else "$ADB" "$@"; fi
}
ash() { a shell "$@"; }
# asu <command>：以 root 跑；注意调用方自己保证 command 里没有未转义的单引号
asu() { a shell su -c "$1"; }

# wait_adb [秒]：等 adb 恢复（打靶 / kill zygote 会掉线 30–60s）
wait_adb() {
  local max="${1:-150}" t=0
  while [ "$t" -lt "$max" ]; do
    if a get-state >/dev/null 2>&1; then
      [ "$t" -gt 0 ] && say "adb 已恢复（等了 ${t}s）"
      return 0
    fi
    sleep 5; t=$((t+5))
    [ $((t % 30)) -eq 0 ] && warn "adb 还没回来（${t}s），打靶后的软重启属正常"
  done
  return 1
}

need_device() {
  command -v "$ADB" >/dev/null 2>&1 || die "找不到 adb（用 ADB=/path/to/adb 指定）"
  a get-state >/dev/null 2>&1 || wait_adb 30 || die "没有设备在线（adb devices 自查，或用 SERIAL=xxx 指定）"
  local b
  b=$(ash getprop sys.boot_completed 2>/dev/null | tr -d '\r')
  [ "$b" = "1" ] || die "设备还没 boot_completed=1"
}

# ---- 资产 ----
asset_names() { printf '%s\n' "$ASSETS" | cut -d'|' -f1; }

# 计算文件 sha256（多后端：sha256sum / shasum / python / node）
# 本机 MSYS 没有 sha256sum/shasum/openssl，只有 node，所以必须多后端。
sha256_file() {
  local f="$1"
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$f" | cut -d' ' -f1
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$f" | cut -d' ' -f1
  elif command -v python >/dev/null 2>&1 || command -v node >/dev/null 2>&1; then
    # python/node 是 Windows 原生程序，不认 MSYS 的 /d/... 路径，必须先转成 d:/...
    local wf="$f"
    if command -v winpath >/dev/null 2>&1; then wf="$(winpath "$f")"; fi
    if command -v python >/dev/null 2>&1; then
      python -c 'import hashlib,sys;print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$wf" 2>/dev/null && return 0
    fi
    if command -v node >/dev/null 2>&1; then
      node -e 'const c=require("crypto"),f=require("fs");console.log(c.createHash("sha256").update(f.readFileSync(process.argv[1])).digest("hex"))' "$wf" 2>/dev/null && return 0
    fi
    echo ""
  else
    echo ""
  fi
}

check_assets() {
  local missing=0 name
  for name in $(asset_names); do
    if [ ! -f "$ASSET_DIR/$name" ]; then
      warn "缺资产: $ASSET_DIR/$name"
      missing=$((missing+1))
    fi
  done
  if [ "$missing" -gt 0 ]; then
    hr
    cat <<'EOF'
二进制资产不进 git（体积 + 授权原因），需要先准备好：

  方式 A（推荐）：从 GitHub Release 下载 assets 包，解压到 ne5s-app/assets/
  方式 B：自己编译（见 docs/03-GhostLock临时root.md、docs/04-KernelSU移植.md）

也可以用 ASSET_DIR=/other/path 指向已有的资产目录。
EOF
    hr
    return 1
  fi
  return 0
}

# ---- 设备端读取 ----
# dev_pid_of <name>：取最后一个匹配的 pid（zygote/system_server 重建后会有多个）
dev_pid_of() {
  ash "pidof $1 2>/dev/null | tr ' ' '\\n' | tail -1" 2>/dev/null | tr -d '\r'
}

# dev_count <pattern> <file>：grep -c，空结果归零
dev_count() {
  local n
  n=$(ash "grep -c '$1' $2 2>/dev/null" 2>/dev/null | tr -d '\r')
  echo "${n:-0}"
}
# dev_version <pkg>：设备上已安装的 versionName，没装返回空
dev_version() {
  ash "dumpsys package $1 2>/dev/null | grep -m1 versionName" 2>/dev/null \
    | tr -d '\r' | sed 's/.*versionName=//'
}
