#!/usr/bin/env bash
# 本机专用入口（不随 Release 分发）。
# 用法：bash local/run.sh [status|run|fresh|clean|recover] [--retry=N ...]
set -euo pipefail

HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)

ADB="${ADB:-D:/Data/SDK/Android/platform-tools/adb.exe}"
[ -x "$ADB" ] || ADB="$ROOT/deploy/runtime/platform-tools/adb.exe"
PY="$ROOT/deploy/runtime/python/python.exe"
if [ ! -x "$PY" ]; then PY=$(command -v python || command -v python3 || true); fi
[ -n "${PY:-}" ] || { echo "[FATAL] no python"; exit 2; }
[ -x "$ADB" ] || { echo "[FATAL] no adb: $ADB"; exit 2; }

export ADB
export SERIAL="${SERIAL:-34493389160027Q}"
export ASSET_DIR="${ASSET_DIR:-$ROOT/ne5s-app/assets}"

NEO5S="$ROOT/deploy/ne5s.py"
cmd="${1:-run}"
if [ $# -gt 0 ]; then shift; fi

echo "[local] root=$ROOT"
echo "[local] adb=$ADB serial=$SERIAL"
echo "[local] assets=$ASSET_DIR"
echo "[local] cmd=$cmd $*"

case "$cmd" in
  status)  exec "$PY" "$NEO5S" probe ;;
  run)     exec "$PY" "$NEO5S" all "$@" ;;
  clean)   exec "$PY" "$NEO5S" reset "$@" ;;
  recover) exec "$PY" "$NEO5S" recover "$@" ;;
  fresh)
    "$PY" "$NEO5S" reset || { echo "[FATAL] reset failed"; exit 3; }
    exec "$PY" "$NEO5S" all "$@"
    ;;
  -h|--help|help)
    cat <<'EOF'
local/run.sh —— 本机专用（只在当前 PC 上跑，不随 Release 分发）

  status   只读探测设备（不改任何东西）
  run      一条龙：预检 -> boot 闸门 -> 装管理器 -> 投放 -> 段 A -> 段 B
  fresh    真·全新：清 /data/adb + 卸四个 App + 重启，然后 run
  clean    只清空（清 /data/adb + 卸 App + 重启），不打靶
  recover  KSU 还在但 Vector 失效时，不重打靶重建注入

  额外参数原样透传给 deploy/ne5s.py，例如：
    bash local/run.sh run --retry=1
    bash local/run.sh run --no-managers
EOF
    ;;
  *) echo "[FATAL] unknown subcommand: $cmd (try --help)"; exit 2 ;;
esac
