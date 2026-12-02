#!/usr/bin/env bash
# activate.sh —— Linux / macOS / Git-Bash 一键入口（Windows 优先用 activate.cmd / activate.ps1）
# 只做一件事：找到 python3，把控制权交给包根的 activate.py。
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$HERE"
[ -f "$ROOT/activate.py" ] || ROOT="$(cd "$HERE/.." && pwd)"
if [ ! -f "$ROOT/activate.py" ]; then
  echo "[FATAL] 找不到 $ROOT/activate.py（请在解压后的包根执行）" >&2
  exit 1
fi

PY=""
for c in python3 python; do
  if command -v "$c" >/dev/null 2>&1 && "$c" -c "import sys; assert sys.version_info >= (3, 8)" >/dev/null 2>&1; then
    PY="$c"; break
  fi
done
if [ -z "$PY" ]; then
  echo "[FATAL] 找不到 Python 3.8+（Windows 包内自带，Linux 需要自己装 python3）" >&2
  exit 1
fi

# 有自带 adb 就优先用它（Windows 的包内 runtime 在 Git-Bash 下也能跑）
for d in "$HERE/runtime/platform-tools" "$ROOT/runtime/platform-tools"; do
  if [ -x "$d/adb" ] || [ -x "$d/adb.exe" ]; then PATH="$d:$PATH"; export PATH; break; fi
done

exec "$PY" "$ROOT/activate.py" "$@"
