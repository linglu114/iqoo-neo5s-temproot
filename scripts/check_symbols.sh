#!/usr/bin/env bash
# 静态比对：ko 的未定义符号是否都在设备内核符号表里
# 用法: bash scripts/check_symbols.sh [ko路径] [设备符号表]
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
KO="${1:-$ROOT/ksu-build/kernelsu_dev.ko}"
SYMS="${2:-$ROOT/ghostlock/syms_all.txt}"

aarch64-linux-gnu-nm -u "$KO" | sed 's/^ *U //' | sort -u > /tmp/ko_undef.txt
awk '{print $3}' "$SYMS" | sort -u > /tmp/dev_syms.txt

echo "ko 未定义符号: $(wc -l < /tmp/ko_undef.txt)"
echo "设备符号表:    $(wc -l < /tmp/dev_syms.txt)"

comm -23 /tmp/ko_undef.txt /tmp/dev_syms.txt > /tmp/ko_missing.txt
echo "MISSING:       $(wc -l < /tmp/ko_missing.txt)"
cat /tmp/ko_missing.txt
