#!/usr/bin/env bash
# deploy/00-fetch-assets.sh —— 取回 13 个二进制资产（git 里只有脚本，二进制不入库）
#
# 三种来源，按优先级：
#   1) 本地目录：NEO5S_ASSET_SRC=/path/to/assets     最快，从已有机器拷
#   2) HTTP(S)： ASSET_URL_BASE=https://.../download   逐项下载（Release）
#   3) 自行编译（见 docs/02、docs/04，需要 WSL + clang11 + 内核树）
#
# 产物落到 ne5s-app/assets/，逐项与 deploy/assets.manifest 的 sha256 比对，全对才返回 0。
#
# 例：
#   NEO5S_ASSET_SRC=/d/backup/neo5s-assets bash deploy/00-fetch-assets.sh
#   ASSET_URL_BASE=https://github.com/<user>/<repo>/releases/download/v0.1-assets bash deploy/00-fetch-assets.sh
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
. "$ROOT/deploy/lib.sh"

MANIFEST="$ROOT/deploy/assets.manifest"

if [ ! -f "$MANIFEST" ]; then
  die "缺 $MANIFEST —— 它不是自动的，需要用一台已有资产的机器跑 bash deploy/dev/pack-assets.sh 生成"
fi

mkdir -p "$ASSET_DIR"

ok=0; skip=0; fail=0
while read -r sha size name; do
  [ -z "${name:-}" ] && continue
  dst="$ASSET_DIR/$name"
  cur=""
  if [ -f "$dst" ]; then cur="$(sha256_file "$dst")"; fi
  if [ -n "$cur" ] && [ "$cur" = "$sha" ]; then
    say "skip $name（已存在且 sha256 一致）"
    skip=$((skip+1))
    continue
  fi

  if [ -n "${NEO5S_ASSET_SRC:-}" ] && [ -f "$NEO5S_ASSET_SRC/$name" ]; then
    cp -f "$NEO5S_ASSET_SRC/$name" "$dst"
  elif [ -n "${ASSET_URL_BASE:-}" ]; then
    url="${ASSET_URL_BASE%/}/$name"
    say "下载 $name <- $url"
    if command -v curl >/dev/null 2>&1; then
      curl -fL --retry 3 --connect-timeout 20 -o "$(winpath "$dst")" "$url" || { warn "下载失败 $name"; fail=$((fail+1)); continue; }
    elif command -v wget >/dev/null 2>&1; then
      wget -O "$(winpath "$dst")" "$url" || { warn "下载失败 $name"; fail=$((fail+1)); continue; }
    else
      die "没有 curl/wget，改用 NEO5S_ASSET_SRC 本地目录"
    fi
  else
    warn "没有来源：$name —— 设 NEO5S_ASSET_SRC=<本地资产目录> 或 ASSET_URL_BASE=<下载前缀>"
    fail=$((fail+1))
    continue
  fi

  got=""
  if [ -f "$dst" ]; then got="$(sha256_file "$dst")"; fi
  if [ "$got" = "$sha" ]; then
    say "ok   $name  $size B"
    ok=$((ok+1))
  else
    warn "sha256 不匹配/文件缺失: $name（期望 ${sha:0:12}… 实际 ${got:0:12}…）"
    rm -f "$dst"
    fail=$((fail+1))
  fi
done < "$MANIFEST"

echo
say "结果：新取 $ok 项、已存在 $skip 项、失败 $fail 项"
if [ "$fail" != "0" ]; then
  die "还有 $fail 个资产没就绪，run-all 会拒绝启动"
fi
say "FETCH_OK —— 现在可以 bash deploy/run-all.sh"