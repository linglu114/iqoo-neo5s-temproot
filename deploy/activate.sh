#!/usr/bin/env bash
# 一键激活：解压后直接 bash activate.sh   （Windows 上优先用 activate.cmd / activate.ps1）
#
# 做的事：检查 adb / python → 指向包内 assets → 走 deploy/run-all.sh（预检 / boot 闸门 / 重试）
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"

# 资产目录：外部传了就用外部的；否则包内 assets/；再否则退回主仓库的 ne5s-app/assets
ASSET_DIR="${ASSET_DIR:-}"
if [ -z "$ASSET_DIR" ]; then
  if [ -d "$HERE/assets" ]; then
    ASSET_DIR="$HERE/assets"
  elif [ -d "$HERE/../ne5s-app/assets" ]; then
    ASSET_DIR="$(cd "$HERE/../ne5s-app/assets" && pwd)"
  else
    ASSET_DIR="$HERE/assets"
  fi
fi
export ASSET_DIR

ADB_BIN="${ADB:-adb}"
if ! command -v "$ADB_BIN" >/dev/null 2>&1 && [ ! -x "$ADB_BIN" ]; then
  echo "[FATAL] 找不到 adb（$ADB_BIN）。装 Android platform-tools，或用 ADB=/path/to/adb 指定" >&2
  exit 1
fi

# slide.py 需要 Python 3（采样地址聚类），缺了会在段 A 中途才失败，提前拦住
if ! command -v python >/dev/null 2>&1 && ! command -v python3 >/dev/null 2>&1 && ! command -v py >/dev/null 2>&1; then
  echo "[FATAL] 找不到 python（求 KASLR slide 需要 Python 3）。装 Python 3 后重试" >&2
  exit 1
fi

# 两种布局都支持：包根/activate.sh + 包根/deploy/run-all.sh，或仓库内 deploy/activate.sh
if [ -f "$HERE/deploy/run-all.sh" ]; then
  RUN_ALL="$HERE/deploy/run-all.sh"
else
  RUN_ALL="$HERE/run-all.sh"
fi

cd "$(dirname "$RUN_ALL")"
exec bash "$RUN_ALL" "$@"
