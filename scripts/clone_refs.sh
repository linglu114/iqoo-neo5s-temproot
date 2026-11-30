#!/usr/bin/env bash
# 重建 refs/ 下的参考仓库（这些仓库体积大，不进 git）
# 用法: bash scripts/clone_refs.sh
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REF="$ROOT/refs"
mkdir -p "$REF"

clone() {
  local url="$1" dir="$2"
  if [ -d "$REF/$dir/.git" ]; then
    echo "[skip] $dir 已存在"
  else
    echo "[clone] $dir <- $url"
    git clone --depth 1 "$url" "$REF/$dir" || echo "[!] $dir 失败"
  fi
}

# 1) iQOO Z6 临时 root（pr.c 的来源；GPL 研究记录）
#    https://github.com/bxffhss/iqoo-z6-temp-root
clone https://github.com/bxffhss/iqoo-z6-temp-root iqoo-z6-temp-root

# 2) vivo Pad5 临时 root（越狱模式 late-load 的实证 README）
clone https://github.com/cv-superding/vivo-pad5-temp-root vivo-pad5-temp-root

# 3) ic-timer-lpe（CVE-2026-98260，含 ksud handoff 脚本范例）
clone https://github.com/kzktor/ic-timer-lpe ic-timer-lpe

# 4) KernelPatch（备选 LKM 框架）
clone https://github.com/bmax121/KernelPatch KernelPatch

# 5) 临时 root 工具包备份（社区汇总，确认无 Neo5S 案例）
#    体积大（~33MB），sparse 只取顶层与速查表
if [ ! -d "$REF/temproot-backup" ]; then
  git clone --depth 1 --filter=blob:none --sparse \
    https://github.com/nmsglmg/temproot-tools-backup.git "$REF/temproot-backup" && \
    (cd "$REF/temproot-backup" && git sparse-checkout set --no-cone '/*' '!/**/*.zip') || \
    echo "[!] temproot-backup 失败"
else
  echo "[skip] temproot-backup 已存在"
fi

echo "完成。refs/ 内容："
ls -1 "$REF"
