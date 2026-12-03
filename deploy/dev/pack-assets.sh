#!/usr/bin/env bash
# deploy/dev/pack-assets.sh —— 生成资产清单 manifest（并可打包），供发 Release
#
# 用法：
#   bash deploy/dev/pack-assets.sh            # 只生成 deploy/assets.manifest
#   bash deploy/dev/pack-assets.sh --tar      # 另外打包 deploy/dist/neo5s-assets-v0.1.tar.gz
#
# 为什么需要它：14 个二进制资产（perfips/pr/absmod/*.ko/ksud/三个 zip）不进 git，
# 别人 clone 仓库后必须先用 deploy/00-fetch-assets.sh 取回来才能跑 run-all。
# manifest 记录每项的 sha256 与大小，fetch 脚本用它校验。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
ASSET_DIR="$ROOT/ne5s-app/assets"
MANIFEST="$ROOT/deploy/assets.manifest"
. "$ROOT/deploy/lib.sh"

mkdir -p "$ROOT/deploy/dist"
: > "$MANIFEST.tmp"
missing=0
total=0
for name in $(asset_names); do
  f="$ASSET_DIR/$name"
  if [ ! -f "$f" ]; then
    warn "缺资产: $f"
    missing=$((missing+1))
    continue
  fi
  sha="$(sha256_file "$f")"
  if [ -z "$sha" ]; then die "算不出 sha256（缺 sha256sum/shasum/python/node）"; fi
  size="$(wc -c < "$f" | tr -d " ")"
  printf "%s  %s  %s\n" "$sha" "$size" "$name" >> "$MANIFEST.tmp"
  total=$((total+1))
  say "ok  $name  $size B  ${sha:0:12}…"
done
mv "$MANIFEST.tmp" "$MANIFEST"

echo
say "manifest: $MANIFEST（$total 项）"
if [ "$missing" != "0" ]; then
  die "有 $missing 个资产缺失，manifest 不完整"
fi

if [ "${1:-}" = "--tar" ]; then
  OUT="$ROOT/deploy/dist/neo5s-assets-v0.1.tar.gz"
  ( cd "$ASSET_DIR" && tar -czf "$OUT" $(asset_names) )
  ( cd "$ROOT/deploy/dist" && sha256_file "neo5s-assets-v0.1.tar.gz" > neo5s-assets-v0.1.tar.gz.sha256 )
  say "打包: $OUT  ($(wc -c < "$OUT" | tr -d " ") B)"
  say "校验: $ROOT/deploy/dist/neo5s-assets-v0.1.tar.gz.sha256"
fi

say "PACK_OK"