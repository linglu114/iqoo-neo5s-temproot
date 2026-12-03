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
python - "$SRC" "$DST/SKILL.md" <<'PY'
import hashlib, sys
for p in sys.argv[1:]:
    d = open(p, 'rb').read()
    print("%s  %d B  %s" % (hashlib.sha256(d).hexdigest(), len(d), p))
PY
echo "SYNC_OK"
