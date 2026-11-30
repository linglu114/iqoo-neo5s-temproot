#!/usr/bin/env bash
# 编译 GhostLock 打靶所需的两个 aarch64 二进制
#   build/prbin    : exploit 主程序（源自 refs/iqoo-z6-temp-root/cm57/pr.c）
#   build/perfips  : perf 采样器（自写，静态链接，保证在 Android 上可跑）
#
# 依赖：Android NDK clang（默认 NDK 28.2，可用环境变量 CLANG 覆盖）
set -u

CLANG="${CLANG:-D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/clang.exe}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
GH="$ROOT/ghostlock"
PR_SRC="$ROOT/refs/iqoo-z6-temp-root/cm57/pr.c"

mkdir -p "$GH/build"

if [ ! -f "$PR_SRC" ]; then
  echo "[!] 缺 pr.c：$PR_SRC" >&2
  echo "    先跑 scripts/clone_refs.sh 拉取参考仓库" >&2
  exit 1
fi

echo "[1/2] pr.c -> build/prbin"
"$CLANG" --target=aarch64-linux-android31 -O2 -fPIE -pie -pthread \
  -Wall -Wno-unused-parameter -Wno-unused-function \
  "$PR_SRC" -o "$GH/build/prbin" || exit 1

echo "[2/2] perfips.c -> build/perfips (static)"
"$CLANG" --target=aarch64-linux-android31 -O2 -static \
  "$GH/perfips.c" -o "$GH/build/perfips" || exit 1

ls -l "$GH/build/prbin" "$GH/build/perfips"
echo "OK"
