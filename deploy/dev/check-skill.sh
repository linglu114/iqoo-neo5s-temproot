#!/usr/bin/env bash
# deploy/dev/check-skill.sh —— 校验 skill 与仓库实际文件是否自洽
#
# 用在改 skill 之后：确保里面引用的脚本/文档都存在，资产清单与实际 ASSETS 一致，
# 判据关键字在脚本里确实有实现。避免「skill 说的东西仓库里没有」这种双线脱节。
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SK="$ROOT/skill/iqoo-neo5s-temproot/SKILL.md"
fail=0

note() { printf '  %s\n' "$*"; }
bad()  { printf '  MISSING/不一致：%s\n' "$*"; fail=1; }

echo "== 1. skill 引用的 deploy 脚本都存在 =="
for f in $(grep -oE 'deploy/[A-Za-z0-9._-]+\.sh' "$SK" | sort -u); do
  if [ -f "$ROOT/$f" ]; then note "ok  $f"; else bad "$f"; fi
done

echo "== 2. skill 引用的 docs 都存在 =="
for f in $(grep -oE 'docs/[^ ]+\.md' "$SK" | sort -u); do
  if [ -f "$ROOT/$f" ]; then note "ok  $f"; else bad "$f"; fi
done

echo "== 3. skill 的资产清单与 deploy/lib.sh 的 ASSETS 一致 =="
# shellcheck disable=SC1091
. "$ROOT/deploy/lib.sh"
n=0
for name in $(asset_names); do
  n=$((n+1))
  if grep -q "$name" "$SK"; then note "ok  $name"; else bad "skill 未提资产 $name"; fi
done
echo "  资产总数=$n"
grep -q "$n 个" "$SK" && note "ok  文中写的是 $n 个" || bad "文中资产数量与实际 $n 不一致"

echo "== 4. skill 提到的判据关键字在设备端脚本里存在 =="
for kw in READY_FOR_B ss_so ss_libz zn_procs abort_msg; do
  if grep -rq "$kw" "$ROOT/ghostlock/post_prod2.sh" "$ROOT/ghostlock/injector.sh" "$ROOT/ghostlock/chk3.sh" 2>/dev/null; then
    note "ok  $kw"
  else
    bad "判据关键字 $kw 在设备端脚本里找不到"
  fi
done

echo "== 5. run-all 支持 skill 里写的四个参数 =="
for p in --retry= --reboot --fresh --no-probe --no-managers; do
  if grep -q -- "$p" "$ROOT/deploy/run-all.sh"; then note "ok  $p"; else bad "run-all 不支持 $p"; fi
done

echo "== 5b. 两个管理器 APK 的安装链路完整 =="
for f in deploy/05-managers.sh; do
  if [ -f "$ROOT/$f" ]; then note "ok  $f"; else bad "$f"; fi
done
grep -q "LOCAL_ASSETS" "$ROOT/deploy/lib.sh" && note "ok  lib.sh 标注了仅本地资产" || bad "lib.sh 缺 LOCAL_ASSETS"
grep -q "is_local_asset" "$ROOT/deploy/01-setup.sh" && note "ok  01-setup 不推 APK" || bad "01-setup 会把 APK 推到设备"
grep -q "05-managers" "$ROOT/deploy/run-all.sh" && note "ok  run-all 带管理器步骤" || bad "run-all 没调 05-managers"
grep -q "05-managers.sh" "$ROOT/deploy/dev/make-release.sh" && note "ok  打包会带上 05-managers" || bad "make-release 没带 05-managers"
for a in ksu-manager.apk vector-manager.apk; do
  grep -q "$a" "$ROOT/deploy/lib.sh" && note "ok  ASSETS 含 $a" || bad "ASSETS 缺 $a"
done

echo "== 6. 三个入口都在，且都走 Python 线（不需要 Git Bash） =="
for f in deploy/activate.sh deploy/activate.cmd deploy/activate.ps1 activate.py deploy/ne5s.py; do
  if [ -f "$ROOT/$f" ]; then note "ok  $f"; else bad "$f"; fi
done
if grep -q 'runtime\\python\\python.exe' "$ROOT/deploy/activate.cmd"; then
  note "ok  cmd 优先用包内 python"
else
  bad "cmd 没找包内 runtime\\python（目标机就还得装 Python）"
fi
if grep -q "activate.py" "$ROOT/deploy/activate.cmd" && grep -q "activate.py" "$ROOT/deploy/activate.ps1"; then
  note "ok  cmd / ps1 都转发 activate.py"
else
  bad "Windows 入口没转发 activate.py"
fi
if grep -q "activate.py" "$ROOT/deploy/activate.sh"; then note "ok  activate.sh 转发 activate.py"; else bad "activate.sh 没转发 activate.py"; fi
if grep -q "activate.cmd" "$ROOT/deploy/dev/make-release.sh" && grep -q "activate.py" "$ROOT/deploy/dev/make-release.sh"; then
  note "ok  打包会带上三个入口 + activate.py"
else
  bad "make-release 没带全入口"
fi

echo "== 7. Release 包开箱即用（子代理实测暴露的三个坑已修） =="
if grep -q 'ROOT_DIR/assets' "$ROOT/deploy/lib.sh"; then
  note "ok  lib.sh 会自动找到 <root>/assets（Release 包布局）"
else
  bad "lib.sh 没有 Release 包布局回退，包里跑 run-all 会 FATAL 资产不全"
fi
if grep -q "MSYS2_ARG_CONV_EXCL" "$SK" && grep -q "MSYS2_ARG_CONV_EXCL" "$ROOT/deploy/README.md"; then
  note "ok  skill 与 README 都给了 MSYS 转义正确的取证命令"
else
  bad "缺可直接复制的取证命令（MSYS2_ARG_CONV_EXCL）"
fi
if grep -q "没有 .tee." "$SK"; then
  note "ok  skill 写明本机没有 tee（别用 | tee）"
else
  bad "skill 未提示 tee 缺失"
fi
if grep -q "已知非致命" "$SK"; then
  note "ok  skill 注明 fixuts errno=22 非致命"
else
  bad "skill 未注明 fixuts 失败非致命，会误导 Agent 重启"
fi

echo "== 8. 路径即入口：SKILL.md 在包根第一层，Agent 一眼能看到（任意解压位置） =="
# 模式里含 $ / ( ) 等字符时一律用 grep -F：WinuxCmd 的 grep 把 $ 当锚点，裸 -q 会误报 MISSING
if grep -q "0.0 第一步：确认包根" "$SK"; then note "ok  skill 有 §0.0 包根确认"; else bad "skill 缺 §0.0（粘贴路径后 Agent 不知道包根）"; fi
if grep -q "包根 = 我所在的那个目录" "$SK"; then note "ok  写明包根=SKILL.md 所在目录"; else bad "skill 没写包根推导规则"; fi
if grep -q "往上" "$SK" && grep -q "两级" "$SK"; then note "ok  兼容仓库布局（往上两级）"; else bad "skill 没写仓库布局回退"; fi
if grep -q '被复制到' "$SK"; then note "ok  明确禁止复制 skill 目录"; else bad "skill 没禁止复制到 ~/.dsh/skills"; fi
if grep -Fq 'cd "$ROOT"' "$SK"; then note "ok  命令以 cd \"\$ROOT\" 为前提"; else bad "命令没以包根为前提"; fi
if grep -Fq 'cp "$ROOT/skill/iqoo-neo5s-temproot/SKILL.md" "$STAGE/SKILL.md"' "$ROOT/deploy/dev/make-release.sh"; then
  note "ok  打包把 SKILL.md 放在包根第一层"
else
  bad "make-release 没把 SKILL.md 放包根（使用者要在子目录里找）"
fi
if grep -Fq 'mkdir -p "$STAGE/deploy" "$STAGE/assets"' "$ROOT/deploy/dev/make-release.sh" && ! grep -Fq 'STAGE/skill' "$ROOT/deploy/dev/make-release.sh"; then
  note "ok  包里不再有 skill/ 嵌套目录"
else
  bad "包里还在创建 skill/ 子目录"
fi
for f in deploy/package-AGENTS.md; do
  if [ -f "$ROOT/$f" ]; then note "ok  $f（包根 AGENTS.md 的源）"; else bad "$f"; fi
done
if grep -q "package-AGENTS.md" "$ROOT/deploy/dev/make-release.sh"; then note "ok  打包会把 AGENTS.md 放在包根"; else bad "make-release 没打 AGENTS.md"; fi
if grep -q "复制文件路径" "$ROOT/deploy/dev/make-release.sh"; then note "ok  README 教用户「复制文件路径」"; else bad "包内 README 没写粘贴路径的用法"; fi

grep -q 'setup_driver_exe' "$ROOT/deploy/dev/fetch-runtime.py" || { echo "[SKILL_CHECK] fetch-runtime 缺官方驱动整包支持"; exit 1; }
grep -q 'vivo_usb_driver_2022' "$ROOT/deploy/dev/fetch-runtime.py" || { echo "[SKILL_CHECK] fetch-runtime 未落 vivo_usb_driver_2022.exe"; exit 1; }
grep -q '6013' "$ROOT/skill/iqoo-neo5s-temproot/SKILL.md" || { echo "[SKILL_CHECK] SKILL 未写清本机 PID 6013 不在官方 INF 里"; exit 1; }
grep -q 'def dev_pull' "$ROOT/deploy/ne5s.py" || { echo "[SKILL_CHECK] ne5s.py 缺 dev_pull（中文路径 adb pull 坑）"; exit 1; }
grep -Fq 'dev_pull(' "$ROOT/deploy/ne5s.py" || { echo "[SKILL_CHECK] dev_pull 未被使用"; exit 1; }
echo "== 9. Python 线自洽（包内自带 runtime，目标机零安装） =="
if grep -q "python activate.py" "$SK"; then note "ok  skill 的主命令是 python activate.py"; else bad "skill 没教 python 线"; fi
if grep -q "ne5s.py" "$ROOT/deploy/dev/make-release.sh"; then note "ok  打包带上 deploy/ne5s.py"; else bad "make-release 没带 ne5s.py"; fi
if grep -q "runtime" "$ROOT/deploy/dev/make-release.sh"; then note "ok  打包带上 runtime/"; else bad "make-release 没打 runtime（包内就没有自带 Python/adb）"; fi
if grep -q "^deploy/runtime/" "$ROOT/.gitignore"; then note "ok  deploy/runtime/ 已 gitignore"; else bad ".gitignore 没排除 deploy/runtime/"; fi
if [ -f "$ROOT/deploy/dev/fetch-runtime.py" ]; then note "ok  runtime 可重建（fetch-runtime.py）"; else bad "缺 fetch-runtime.py"; fi
if grep -q "runtime" "$ROOT/deploy/package-AGENTS.md"; then note "ok  包根 AGENTS.md 说明自带依赖"; else bad "package-AGENTS 没说 runtime"; fi

echo "== 10. 项目地图 skill 存在且被 README 引用 =="
PM="$ROOT/skill/neo5s-project-map/SKILL.md"
if [ -f "$PM" ]; then note "ok  skill/neo5s-project-map/SKILL.md"; else bad "缺 project-map skill"; fi
if grep -q 'skill/neo5s-project-map/SKILL.md' "$ROOT/README.md"; then note "ok  README 指向 project-map"; else bad "README 没指向 project-map"; fi
if grep -q '三条铁律' "$PM" 2>/dev/null; then note "ok  project-map 写了铁律"; else bad "project-map 缺铁律"; fi
if grep -q '不可信' "$PM" 2>/dev/null; then note "ok  project-map 标了不可信输出"; else bad "project-map 缺不可信清单"; fi
if grep -q 'neo5s-project-map' "$ROOT/deploy/dev/make-release.sh"; then bad "project-map 不该进 Release 包"; else note "ok  project-map 不进 Release 包"; fi

echo "== 11. 已安装 skill 副本是否新鲜（DSH skill 工具读 ~/.dsh/skills） =="
INST="$HOME/.dsh/skills/iqoo-neo5s-temproot/SKILL.md"
if [ -f "$INST" ]; then
  if grep -Fq 'GW=$(adb shell' "$INST"; then note "ok  已安装副本含 v1.0.2 网络判据"; else bad "已安装副本过期（缺 v1.0.2 网络判据）：跑 bash deploy/dev/sync-skill.sh"; fi
else
  note "skip 本机没装 ~/.dsh/skills 副本"
fi

echo
if [ "$fail" = "0" ]; then echo "SKILL_CHECK_OK"; exit 0; else echo "SKILL_CHECK_FAILED"; exit 1; fi