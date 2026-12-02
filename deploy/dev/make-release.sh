#!/usr/bin/env bash
# deploy/dev/make-release.sh —— 打自包含 Release 包（脚本 + 15 个资产 + 自带 Python/adb）
#
# 产物：deploy/dist/neo5s-temproot-v0.1/            （目录，方便检查）
#       deploy/dist/neo5s-temproot-v0.1.tar.gz      （Linux/macOS Agent 用）
#       deploy/dist/neo5s-temproot-v0.1.zip          （Windows 用户用）
#       deploy/dist/SHA256SUMS
#
# 包内结构：
#   activate.cmd / activate.ps1 / activate.sh   一键入口（Windows 不需要 Git Bash）
#   activate.py                                 真正的入口（Python 3）
#   README.txt                                  极简说明
#   VERSION
#   deploy/                                     ne5s.py + 历史 bash 脚本 + slide.py + manifest
#   assets/                                     15 个二进制（含两个管理器 APK）
#   runtime/python/                             自带 Python 3.12.10 embeddable（10.6 MB）
#   runtime/platform-tools/                     自带 adb（8.9 MB）
#   runtime/drivers/                            从 vivo 官方驱动包提取的 ADB 驱动（约 5 MB，兜底用）
#   SKILL.md                                    给 Agent 的执行手册（包根第一层）
#   AGENTS.md                                   给会自动读工作目录 AGENTS.md 的 Agent
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
VER="v0.1"
NAME="neo5s-temproot-$VER"
DIST="$ROOT/deploy/dist"
STAGE="$DIST/$NAME"
. "$ROOT/deploy/lib.sh"

winp() { if command -v winpath >/dev/null 2>&1; then winpath "$1"; else echo "$1"; fi; }

# ---- 资产必须齐 ----
check_assets || die "资产不全，无法打包（先让 15 个资产就绪）"

# ---- runtime 必须齐（自带 Python / adb）----
[ -x "$ROOT/deploy/runtime/python/python.exe" ] || die "缺 deploy/runtime/python（先跑 python deploy/dev/fetch-runtime.py）"
[ -f "$ROOT/deploy/runtime/platform-tools/adb.exe" ] || die "缺 deploy/runtime/platform-tools/adb.exe"

rm -rf "$STAGE"
mkdir -p "$STAGE/deploy" "$STAGE/assets"

# ---- 脚本 ----
for f in ne5s.py lib.sh slide.py assets.manifest run-all.sh 00-probe.sh 00-fetch-assets.sh \
         01-setup.sh 02-stage-a.sh 03-stage-b.sh 04-recover.sh 05-managers.sh; do
  cp "$ROOT/deploy/$f" "$STAGE/deploy/$f"
done

# ---- 资产（15 项，含文本类 post.sh/injector.sh/chk3.sh/ctrl.txt 与两个管理器 APK）----
for name in $(asset_names); do
  cp "$ASSET_DIR/$name" "$STAGE/assets/$name"
done

# ---- 自带运行时：Python + adb + 驱动兜底 ----
cp -r "$ROOT/deploy/runtime" "$STAGE/runtime"
rm -f "$STAGE/runtime/py.zip"

# ---- skill（放包根第一层，使用者一眼能看到；不再嵌套 skill/ 子目录）----
cp "$ROOT/skill/iqoo-neo5s-temproot/SKILL.md" "$STAGE/SKILL.md"

# ---- 包根 AGENTS.md（给会自动读工作目录 AGENTS.md 的 Agent 一个入口）----
cp "$ROOT/deploy/package-AGENTS.md" "$STAGE/AGENTS.md"

# ---- 入口脚本（cmd / ps1 / sh 三件套 + activate.py）----
cp "$ROOT/activate.py" "$STAGE/activate.py"
cp "$ROOT/deploy/activate.sh" "$STAGE/activate.sh"
cp "$ROOT/deploy/activate.cmd" "$STAGE/activate.cmd"
cp "$ROOT/deploy/activate.ps1" "$STAGE/activate.ps1"
if command -v chmod >/dev/null 2>&1; then chmod +x "$STAGE/activate.sh"; fi   # win_bash 没有 chmod

# ---- README.txt ----
cat > "$STAGE/README.txt" <<EOS
iQOO Neo5S 临时 root + KernelSU + Vector —— 一键包 v0.1
======================================================

这个包自带 Python 与 adb，Windows 上不需要装 Git / Python / platform-tools。
（USB 驱动 Win10/11 也基本不需要；老系统见文末「驱动」）

前置（手机上）：
    1) 开发者选项 → 打开 USB 调试 → 数据线连电脑
    2) 手机上点「允许 USB 调试」

用法（电脑上，手机已连上）：

  Windows（推荐）：
      双击 activate.cmd
      或在 cmd 窗口里：        activate.cmd
      或在 PowerShell 里：     .\activate.ps1

  Linux / macOS：
      python3 activate.py            （需要系统 Python 3.8+；包里的 runtime 只给 Windows）
      或 bash activate.sh

就这一条。脚本会：检查资产 -> 预检内核/参数 -> 本 boot 已打过靶就自动重启 -> 安装
KernelSU-Next 与 Vector 两个管理器 APK -> 推送 -> 打靶拿临时 root -> 装 KernelSU/Vector 模块 ->
注入 -> 自检。全程 3~5 分钟，会重启设备 1~3 次，手机会黑屏闪一下，属正常。

让 AI Agent 干活（推荐，免安装）：
    右键包根第一层的 SKILL.md →「复制文件路径」→ 粘贴给 Agent，
    再说一句：按这个 skill 把手机部署好。
    SKILL.md 就在包根，Agent 一眼能看到；它按 §0.0 确认包根（= SKILL.md 所在目录）后干活，
    所以包解压到哪个盘、哪一层、路径有没有空格中文都不影响。
    ※ 不要把 SKILL.md 复制到 ~/.dsh/skills/：deploy/ 与 assets/ 是相对包根定位的，一搬走就找不到。

常用参数：
    activate.cmd --retry=1     只试 1 次
    activate.cmd --fresh       先清掉 /data/adb 的模块（真·全新机器，需要当前有 root）
    activate.cmd --no-probe    跳过只读探测
    activate.cmd --no-managers 不装两个管理器 APK

成功判据（脚本最后会打印）：
    kernelsu=1
    zygote64: so=3 libz=3
    system_server: so=3 libz=3
    管理器：v3.4.2 / 2.1（KernelSU-Next、Vector 两个 APK 已装到手机）

失败：
    - 打靶没成（SLA 安全闸）= 正常概率事件，脚本会自动重启重试（默认 3 次）
    - 真卡死（手机完全无反应、adb 不回来 90 秒）= 长按电源 10 秒重启，别硬等
    - 内核不是 5.4.281-qgki-g00caa393cdd5 = 脚本直接拒绝，别在别的机型上试
    - 日志在 deploy/.work/run_<时间>/ 下（用 Python 入口时；bash 入口是 deploy/.work/runall*.log）

驱动（Win10/11 + 本机：不用装；只有 adb devices 看不到手机时才看这段）
    实测：手机 ADB 接口（USB\VID_2D95&PID_6013&MI_02）在 Win10/11 上绑的是系统自带的
    winusb.inf（它含 USB\Class_ff&SubClass_42&Prot_01 绑定），没有任何第三方驱动参与。
    官方包里的 android_winusb.inf 只覆盖 PID 6001/6003/6005/6007/6009/600B/600D/6FFB，
    不含本机的 6013 —— 所以它对本机 ADB 也没用。

    包里只带一份：
      runtime\drivers\vivo_usb_driver_2022.exe
          vivo 官方整包（18.9 MB，2022-07-11，Inno Setup）。双击即装，覆盖 vivo ADB、
          fastboot、Qualcomm 9008（qcser.inf 含 PID_9008）、MTK、三星。老系统 / 驱动被改坏
          / 要进 9008 时用它。注意：安装包外壳未签名，里面的 .inf/.cat 是 vivo 签名的。
    先看设备管理器：手机 ADB 接口是不是「未知设备 / Android」。换线换口往往比装驱动有效。

硬约束（已写进脚本）：
    - 全程不刷写任何分区（只用漏洞 + init_module 加载 + /data 下的文件）
    - 临时 root 重启即失效，每次开机要重跑一次 activate.cmd
    - 请只在备用机上跑

给 AI Agent：
    读包根第一层的 SKILL.md（含执行协议与失败矩阵）。
    如果这个文件是被「复制路径」贴进去的，先按它的 §0.0 确认包根并自检，
    不要复制它到技能目录，也不要自己去别处找 deploy/ 脚本。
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
