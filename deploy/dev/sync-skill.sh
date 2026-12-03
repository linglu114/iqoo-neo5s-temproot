#!/usr/bin/env bash
# 把仓库里的 skill 手册同步到 DSH 安装目录（skill 工具读的是那份副本）。
# 改了 skill/iqoo-neo5s-temproot/SKILL.md 之后跑一次；幂等。
set -e
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SRC="$ROOT/skill/iqoo-neo5s-temproot/SKILL.md"
DST="${DSH_SKILL_DIR:-$HOME/.dsh/skills/iqoo-neo5s-temproot}"
[ -f "$SRC" ] || { echo "NO_SRC $SRC"; exit 1; }
mkdir -p "$DST"
cp "$SRC" "$DST/SKILL.md"
echo "SYNC -> $DST/SKILL.md"
# 注意：Windows 版 python 不认 MSYS 的 /d/... 路径，必须 cd 进目录用相对名
HASH='import hashlib,sys;d=open("SKILL.md","rb").read();print("%s  %d B  %s" % (hashlib.sha256(d).hexdigest(), len(d), sys.argv[1]))'
( cd "$ROOT/skill/iqoo-neo5s-temproot" && python -c "$HASH" repo )
( cd "$DST" && python -c "$HASH" installed )
echo "SYNC_OK"
