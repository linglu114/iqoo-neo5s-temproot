#!/usr/bin/env bash
# deploy/dev/make-release.sh —— 打自包含 Release 包（脚本 + 13 个资产 + 一键入口）
#
# 产物：deploy/dist/neo5s-temproot-v0.1/            （目录，方便检查）
#       deploy/dist/neo5s-temproot-v0.1.tar.gz      （Linux/macOS Agent 用）
#       deploy/dist/neo5s-temproot-v0.1.zip          （Windows 用户用）
#       deploy/dist/SHA256SUMS
#
# 包内结构：
#   activate.sh        一键入口
#   README.txt         极简说明
#   VERSION
#   deploy/            run-all + 00~04 + lib.sh + slide.py + manifest
#   assets/            13 个二进制（activate.sh 会把 ASSET_DIR 指到这里）
#   skill/             给 Agent 看的 SKILL.md
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
VER="v0.1"
NAME="neo5s-temproot-$VER"
DIST="$ROOT/deploy/dist"
STAGE="$DIST/$NAME"
. "$ROOT/deploy/lib.sh"

winp() { if command -v winpath >/dev/null 2>&1; then winpath "$1"; else echo "$1"; fi; }

# ---- 资产必须齐 ----
check_assets || die "资产不全，无法打包（先让 13 个资产就绪）"

rm -rf "$STAGE"
mkdir -p "$STAGE/deploy" "$STAGE/assets" "$STAGE/skill/iqoo-neo5s-temproot"

# ---- 脚本 ----
for f in lib.sh slide.py assets.manifest run-all.sh 00-probe.sh 00-fetch-assets.sh 01-setup.sh 02-stage-a.sh 03-stage-b.sh 04-recover.sh; do
  cp "$ROOT/deploy/$f" "$STAGE/deploy/$f"
done

# ---- 资产（13 项，含文本类 post.sh/injector.sh/chk3.sh/ctrl.txt）----
for name in $(asset_names); do
  cp "$ASSET_DIR/$name" "$STAGE/assets/$name"
done

# ---- skill ----
cp "$ROOT/skill/iqoo-neo5s-temproot/SKILL.md" "$STAGE/skill/iqoo-neo5s-temproot/SKILL.md"

# ---- activate.sh ----
cat > "$STAGE/activate.sh" <<'EOS'
#!/usr/bin/env bash
# 一键激活：解压后直接 bash activate.sh
#
# 做的事：检查 adb → 指向包内 assets → 走 deploy/run-all.sh（预检 / boot 闸门 / 重试）
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
export ASSET_DIR="$HERE/assets"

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

cd "$HERE"
exec bash "$HERE/deploy/run-all.sh" "$@"
EOS
if command -v chmod >/dev/null 2>&1; then chmod +x "$STAGE/activate.sh"; fi   # win_bash 没有 chmod

# ---- README.txt ----
cat > "$STAGE/README.txt" <<'EOS'
iQOO Neo5S 临时 root + KernelSU + Vector —— 一键包 v0.1
======================================================

前置（电脑上）：
    - adb（Android platform-tools），手机开 USB 调试并连上
    - Python 3（求 KASLR slide 用；PATH 里有 python/python3/py 即可）

用法（电脑上，手机已开 USB 调试并连上）：

    bash activate.sh

就这一条。脚本会：检查资产 -> 预检内核/参数 -> 本 boot 已打过靶就自动重启 -> 推送 ->
打靶拿临时 root -> 装 KernelSU/Vector 模块 -> 注入 -> 自检。全程 2~4 分钟，会重启设备 1~3 次。

常用参数：
    bash activate.sh --retry=1     只试 1 次
    bash activate.sh --fresh       先清掉 /data/adb 的模块（真·全新机器，需要当前有 root）
    bash activate.sh --no-probe    跳过只读探测

成功判据（脚本最后会打印）：
    kernelsu=1
    zygote64: so=3 libz=3
    system_server: so=3 libz=3

失败：
    - 打靶没成（SLA 安全闸）= 正常概率事件，脚本会自动重启重试（默认 3 次）
    - 真卡死（手机完全无反应、adb 不回来 90 秒）= 长按电源 10 秒重启，别硬等
    - 内核不是 5.4.281-qgki-g00caa393cdd5 = 脚本直接拒绝，别在别的机型上试

硬约束（已写进脚本）：
    - 全程不刷写任何分区（只用漏洞 + init_module 加载 + /data 下的文件）
    - 临时 root 重启即失效，每次开机要重跑一次 activate.sh
    - 请只在备用机上跑

给 AI Agent：读 skill/iqoo-neo5s-temproot/SKILL.md（含执行协议与失败矩阵）。
EOS

echo "v$VER" > "$STAGE/VERSION"
printf 'built: %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" >> "$STAGE/VERSION"

# ---- 打包 ----
( cd "$DIST" && rm -f "$NAME.tar.gz" "$NAME.zip" )
( cd "$DIST" && tar -czf "$(winp "$DIST/$NAME.tar.gz")" "$NAME" )

if command -v 7z >/dev/null 2>&1 || [ -x "/d/Program Files/7-Zip/7z.exe" ]; then
  SZ="$(command -v 7z 2>/dev/null || echo "/d/Program Files/7-Zip/7z.exe")"
  ( cd "$DIST" && "$SZ" a -tzip -mx=1 "$(winp "$DIST/$NAME.zip")" "$NAME" >/dev/null )
  say "zip: $DIST/$NAME.zip"
else
  warn "没有 7z，跳过 zip（只出 tar.gz）"
fi

( cd "$DIST" && { for f in "$NAME.tar.gz" "$NAME.zip"; do [ -f "$f" ] && printf '%s  %s\n' "$(sha256_file "$f")" "$f"; done; } > SHA256SUMS )

echo
say "目录: $STAGE"
ls -l "$DIST" | sed 's/^/  /'
echo
cat "$DIST/SHA256SUMS"
say "RELEASE_OK"