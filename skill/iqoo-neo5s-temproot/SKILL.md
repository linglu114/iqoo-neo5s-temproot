---
name: iqoo-neo5s-temproot
description: 在 iQOO Neo5S（V2154A / PD2154，Android 14，内核 5.4.281-qgki-g00caa393cdd5）上，不改变启动链状态、不刷写任何分区，通过 GhostLock 内核漏洞拿临时 root，再用 init_module 加载自编译的 KernelSU-Next 模块让管理器接管，并注入 Vector（Xposed）框架。本 skill 同时是给 AI Agent 的执行手册：仓库内有固化的一键入口 deploy/ne5s.py（Windows 包内自带 Python 与 adb，无需 Git Bash），按本文件的协议执行即可完成部署与排障。当用户要在 vivo/iQOO 锁 BL 机器上取临时 root、装 KernelSU、跑 Xposed，或要复现/排障这条链路时使用。Deploy temporary root + KernelSU + Vector (Xposed) on a bootloader-locked iQOO Neo5S without flashing any partition, using the GhostLock kernel exploit and an in-memory KernelSU LKM.
---

# iQOO Neo5S 临时 root / KernelSU / Vector 部署

**只利用漏洞、不刷写任何分区**：BL 保持锁定，重启即还原。
适用于 iQOO Neo5S（V2154A / PD2154）`PD2154_A_9.9.2` / Android 14 / 内核 `5.4.281-qgki-g00caa393cdd5`。

仓库提供两条等效路径：

| 路径 | 入口 | 适用 |
|---|---|---|
| **一键线（人）** | `activate.cmd`（Windows）/ `activate.ps1` / `python activate.py` | 一条命令到底（预检 + boot 闸门 + 自动重试 + 日志归档） |
| **Agent 线** | 本文件 + `python activate.py` 的分步子命令 | AI Agent 按下面的协议执行，逐步核对判据 |
| **bash 线（兼容）** | `bash deploy/run-all.sh` | 已有 bash 环境的人 / 旧脚本，行为与 Python 线一致 |

三条线用的是同一批逻辑，**不要自己发明命令**。

> 自动化提醒：`activate.cmd` 结束时默认 `pause`（等人按键，日志才看得见）。你作为 Agent 调它时先 `set NEO5S_NO_PAUSE=1`，否则命令永远不返回；直接调 `python activate.py ...` 则不受影响。Python 线是主线：Release 包里自带
`runtime/python`（Python 3.12 embeddable）与 `runtime/platform-tools/adb.exe`，
所以**目标机器不需要 Git、不需要 Python、不需要 platform-tools**。

Agent 线两种进入方式，等价：

- **① 免安装（推荐，本包的设计）**：Release 包里本文件就在**包根第一层** `SKILL.md`；用户右键复制它的路径贴给 Agent，Agent 按 §0.0 确认包根后直接干活。
- ② 作为已安装 skill 加载（仓库里的 `skill/iqoo-neo5s-temproot/` 版本）。

> 本文件**不需要、也不应该**被复制到 `~/.dsh/skills/`：`deploy/` 与 `assets/` 相对包根定位，
> 一搬走就全找不到（这正是下面 §0.0 要解决的问题）。

> **Windows 主机：不再需要 Git Bash**
> - **人是操作者**：双击 `activate.cmd`（或 PowerShell 里 `.\activate.ps1`）。
>   入口先找包内 `runtime\python\python.exe`，找不到才退回系统 `py`/`python`，最后才提示装 Python。
> - **你是 Agent**：在包根跑 `python activate.py`（若 PATH 里没有 python，直接用包内解释器
>   `./runtime/python/python.exe activate.py`，Git-Bash 里也能跑）。
>   环境变量 `ADB` / `SERIAL` / `ASSET_DIR` 仍然有效；子命令与参数见 `python activate.py --help`。

---

## 0.0 第一步：确认包根（我就在包根，一眼能看到）

**在 Release 包里，本文件就在包根第一层**：

```
neo5s-temproot-v0.1/
├── SKILL.md      ← 我（不用进子目录找）
├── AGENTS.md
├── activate.cmd / .ps1 / .sh
├── assets/  deploy/  README.txt
```

所以：**如果我是被「复制文件路径」贴进来的，包根 = 我所在的那个目录**，不用做任何路径运算。
（开发仓库里的副本在 `<仓库>/skill/iqoo-neo5s-temproot/SKILL.md`，那时包根 = 我的目录再往上**两级**。）

两种布局用同一个判据认出来——**包根一定同时有 `deploy/ne5s.py`、`activate.py` 和 `assets/`（或 `ne5s-app/assets/`）**。
注意 `activate.cmd` **不是**判据：只有 Release 包根才有它，仓库布局根目录没有（在 `deploy/` 下）：

```bash
# SKILL 换成你的实际路径；路径含空格/中文/括号必须整体加引号
SKILL="/d/下载/neo5s-temproot-v0.1/SKILL.md"

ROOT="$(cd "$(dirname "$SKILL")" && pwd)"          # 先假设我就在包根
if [ ! -f "$ROOT/deploy/ne5s.py" ]; then            # 不在，就当仓库布局：我的目录再往上两级
  ROOT="$(cd "$ROOT/../.." && pwd)"
fi
ls "$ROOT/deploy/ne5s.py" "$ROOT/activate.py" | head
[ -d "$ROOT/assets" ] || [ -d "$ROOT/ne5s-app/assets" ] || echo "NO_ASSETS"
```

两个文件 + 一个 assets 目录都在 ⇒ 后面所有 `bash deploy/...` 都先 `cd "$ROOT"` 再执行。
缺任何一样 ⇒ 说明路径不对（或包没解压完整），停下来问用户，不要自己去别处找脚本。

补充规则：

- 用户如果复制的是**目录**：目录里若有 `SKILL.md` 且同级有 `deploy/`，那就是包根。
- 如果 Agent 只能访问工作目录：请用户把工作目录设为**包根**，再按 §0 执行。
- **不要**把本文件复制到别的技能目录后再跑——`deploy/` 与 `assets/` 是相对包根定位的，搬走就断。
- 路径里的空格、中文、`&`、括号都可能出现：所有路径一律双引号包住；给 `adb push` 的源路径用
  Windows 形式（`D:/...`），见 `deploy/lib.sh` 的 `winpath()`。

---

## 0. Agent 执行协议（读到这里先照做）

0. **先按 §0.0 定位包根并自检**；下文所有命令都默认已在包根（`cd "$ROOT"`）下执行。

1. **先探测，再动手**：跑 `python activate.py probe`（在包根），把输出与 §2 的表逐项核对。任一项不符就停下来说明原因，不要试。
2. **只走固化入口**：`python activate.py setup` → `stage-a` → `stage-b`（或者直接 `python activate.py` 一条到底）。
   等价的 bash 脚本 `deploy/01-setup.sh`/`02-stage-a.sh`/`03-stage-b.sh`/`run-all.sh` 仍然存在且行为一致，但**不要手敲单条 adb 命令做部署**。
3. **每次 `adb reboot` 后必须确认 `sys.boot_completed=1`** 再继续；否则后续命令全部会打在没起来的系统上。
4. **失败先看矩阵**（§6），不要改参数重试、不要刷机、不要尝试改变启动链状态。
5. **真卡死立即停手**（§7）：脚本会等 180s，等不到就明确报「请长按电源 10 秒」，此时不要继续发 adb 命令。
6. **完成后必须贴证据**：`/proc/modules` 有 kernelsu、`ss_so>=3`、`ss_libz>=3` 三行实际输出，而不是「应该成功了」。
7. **一次开机一枪**：同一 boot 内绝不第二次打靶（会内核 hang，只能长按电源）。
8. **本机工具环境是缺件 MSYS**：没有 `tee` / `chmod` / `sha256sum` / `paste` / `cygpath` / `which` / `stat`（用 `command -v` 代替 `which`）。
   重定向一律 `> log 2>&1`（不要 `| tee`，会让整条命令在启动前就失败）。
9. **取证命令必须带 `MSYS2_ARG_CONV_EXCL='*'`**：否则 adb 的 `/data/local/tmp/...` 会被改写成 Windows 路径。
   这条只对 Git-Bash / MSYS 成立；**纯 PowerShell 7 没有 MSYS 路径改写**，直接用包内 `runtime\platform-tools\adb.exe` 即可，不要 export 这个变量（§5.1 末尾给了 PowerShell 写法）。
   §5 已给三条可直接复制的命令。

---

## 1. 何时使用

- 用户要在锁 BL 的 vivo/iQOO 机器上 root，但不想/不能解锁
- 要装 KernelSU（管理器显示「工作中 · LKM (GKI1)」）或跑 Xposed（Vector）
- 要排查这条链路为什么卡住（打靶失败 / 模块加载失败 / Vector 未注入）

**适用范围（写死在入口里，不满足直接拒绝）**：只对 **iQOO Neo5S（`PD2154` / V2154A）+ 固件 `PD2154_A_9.9.2` + 内核
`5.4.281-qgki-g00caa393cdd5`** 成立。`ne5s.py` 的 `check_scope()` 在打靶前读 `ro.product.device` /
`ro.build.display.id` / `uname -r` 三者比对：

- 型号不是 `PD2154` ⇒ 直接停，不做任何写操作；
- 内核不是 `5.4.281-qgki-g00caa393cdd5` ⇒ 直接停（`ctrl.txt` 的符号地址只对这一个内核成立，
  换内核必须重做符号表，见 `docs/04-KernelSU移植.md`）；
- 固件不是 `PD2154_A_9.9.2` ⇒ 默认停；确要在该系统上试才设 `ALLOW_OTHER_BUILD=1`。

**不适用**：其他机型、其他固件、其他内核。不要试。

---

## 2. 前置检查

```bash
cd "$ROOT"                  # §0.0 推出来的包根
python activate.py probe    # 没有系统 python 就用 ./runtime/python/python.exe
```

| 键 | 期望 | 不符时怎么办 |
|---|---|---|
| `kernel` | `5.4.281-qgki-g00caa393cdd5` | 直接停手，不要试 |
| `flash_locked` | `1` | 说明设备已解锁，本流程不适用 |
| `boot_shot` | `no` | `yes` ⇒ 本 boot 已打过靶，先 `adb reboot`（`run-all.sh` 会自动处理） |
| `perf_event_paranoid` | `-1` | 采样会不足，先确认内核参数 |
| `kptr_restrict` | 可为空 | 空值属正常，`post.sh` 打靶后会置 0，不用管 |
| `dev_*` 14 项打靶资产 | 数字，不是 `MISSING` | 跑 `python activate.py fetch`（Release 包不需要，资产已内置）或 `python activate.py setup` 投放 |
| `dev_ksu-manager.apk` / `dev_vector-manager.apk` | **恒为 `MISSING` 属正常** | 这两个 APK 只在 `managers` 步骤本地安装、从不推送，不要为此停下 |

`python activate.py`（不带子命令 = all）会把这张表自动检查一遍（内核不符直接退出，不碰设备）。
**不需要检查**「有没有装 Python / adb / Git」：Release 包自带 `runtime/python` 与 `runtime/platform-tools/adb.exe`，
`activate.cmd` 会优先用它们。只有 runtime 目录被删掉时才需要系统 python。

---

## 3. 资产（不在 git 里）

需要 16 个文件：`perfips`、`pr`、`absmod`、`kernelsu_prod.ko`、`fixuts_dev.ko`、
`post.sh`、`injector.sh`、`chk3.sh`、`vector_daemon_nomount.sh`、`ctrl.txt`、`ksud`、`meta-overlayfs.zip`、`zygisknext.zip`、`v21.zip`、
`ksu-manager.apk`、`vector-manager.apk`。

最后两个是**管理器 APK**：只在本机用于 `adb install`，**不推送到设备**（`01-setup.sh` 会跳过它们）。

**两种布局，`deploy/lib.sh` 自动识别**：

| 你手上是什么 | 资产在哪 | 要不要设 `ASSET_DIR` |
|---|---|---|
| Release 包（推荐，自包含） | `<包根>/assets/` | 不用，自动找到 |
| git 仓库 | `<仓库>/ne5s-app/assets/` | 不用，自动找到 |
| 资产放在别处 | 任意目录 | 要：`ASSET_DIR=/path/to/assets bash deploy/run-all.sh` |

资产从哪来：Release 包的 `assets/` 直接用；从仓库构建则跑 `python activate.py fetch`（等价 `bash deploy/00-fetch-assets.sh`，
按 `deploy/assets.manifest` 校验 sha256），或自行编译（`ghostlock/build_all.sh`、`ksu-build/`，见 `docs/03` 与 `docs/04`）。

缺文件时 setup 会列出缺哪几项并说明来源，**不会静默跳过**。

除了 16 个资产，Release 包还自带 `runtime/`（不进 git）：

| 目录 | 内容 | 体积 |
|---|---|---|
| `runtime/python/` | Python 3.12 embeddable（`python312._pth` 已加 `..\..\deploy`） | ~11 MB |
| `runtime/platform-tools/` | `adb.exe` + `AdbWinApi.dll` + `AdbWinUsbApi.dll`（37.0.3） | ~8.9 MB |
| `runtime/drivers/` | vivo 官方 USB 驱动**整包** `vivo_usb_driver_2022.exe`（含 ADB / fastboot / EDL / MTK） | 18.9 MB |

**Win10/11 不需要装驱动**：手机 ADB Interface（`USB\VID_2D95&PID_6013&MI_02`）实测绑在系统 inbox 的 `winusb.inf`
上（它含 `USB\Class_ff&SubClass_42&Prot_01` 绑定），本机 `pnputil /enum-drivers` 里 vivo 驱动数为 0。
官方包里的 `android_winusb.inf` 只覆盖 PID 6001/6003/6005/6007/6009/600B/600D/6FFB，**不含 6013**，对本机 ADB 也无用。

包里只带**一份**驱动（精确的 ADB 子集已删，见 `docs/07` §4.22）：

| 文件 | 用途 |
|---|---|
| `runtime\drivers\vivo_usb_driver_2022.exe` | vivo 官方整包 18.9 MB。ADB / fastboot / **EDL**（`qcser.inf` 含 `PID_9008`）/ MTK / 三星。老系统、驱动被改坏、救砖时双击装。外壳未签名，内含 .inf/.cat 为 vivo 签名。 |

---

## 4. 部署

### 4.1 一键（推荐）

**Windows 上人怎么用**（三选一，效果相同）：

| 方式 | 怎么做 |
|---|---|
| 双击 | 资源管理器里双击包根 `activate.cmd`（会自己找包内 Python 与 adb，控制台不关） |
| cmd | `cd /d <包根>` 然后 `activate.cmd`；带参数如 `activate.cmd --fresh` |
| PowerShell | `cd <包根>; .\activate.ps1`（若被执行策略拦：`powershell -ExecutionPolicy Bypass -File .\activate.ps1`） |

三个入口做的事：找到包内 `runtime\python\python.exe` → 找包内 `runtime\platform-tools\adb.exe` → 跑 `activate.py all`。
**不需要装 Git、Python、platform-tools**；失败时它会打印缺什么，不要把 bash 当唯一正路。

**Agent / 已开 shell 时**，站在 Release 包根（或仓库根）执行，资产路径自动识别，不需要设 `ASSET_DIR`：

```bash
cd "$ROOT"                # §0.0 推出来的包根；路径有空格/中文要加引号
python activate.py                     # 默认最多重试 3 次（= all）
python activate.py all --retry=1        # 只试 1 次，快速验环境
python activate.py all --reboot         # 强制先重启
python activate.py all --fresh          # 先清 /data/adb 的模块（真·全新，需当前有 root）
python activate.py all --no-probe       # 跳过 probe
python activate.py all --no-managers    # 不装两个管理器 APK
```

（上面 `python` 若不在 PATH，用包内的：`./runtime/python/python.exe activate.py`（Git-Bash/类 Unix）
或 `runtime\python\python.exe activate.py`（cmd）。
等价 bash 入口：`bash deploy/run-all.sh`，参数名相同 —— 但它需要 Git Bash，**只在已装 Git 的机器上用**。）

执行顺序：探测 → 预检 → **boot 闸门**（本 boot 已打靶则自动重启）→ 安装两个管理器 APK → 投放资产 → 段 A → 等 adb 恢复 → 段 B。
管理器装不上**不阻塞** root 与注入（只告警）；要单独补装：`python activate.py managers`。
失败自动 `reboot` 重试。`activate.py all` 的每轮日志在 `deploy/.work/run_<时间戳>/`（每个步骤一个独立文件）；**§4.2 那种分步执行不建 run 目录**，输出只在控制台，`deploy/.work/` 下只有采样文件 `ips.txt` / `sample.txt`。

正常耗时：**2–4 分钟**（含必要时的自动重启；2026-12-02 干净设备实测 2m21s）。第一次跑最慢，模块装完后续更快。

### 4.2 分步（失败好定位）

```bash
python activate.py managers    # 安装两个管理器 APK（幂等，已装就跳过；--force 重装）
python activate.py setup       # 投放 14 个打靶资产并校验大小（幂等；两个 APK 不推送）
python activate.py stage-a     # 采样 → 求 slide → 打靶 → KSU → 装模块 → zygiskd（**此步返回时还没 kill zygote**；kill 与注入由它分离出去的 injector.sh 在返回后 30–60 s 内完成，判据看 stage-b）
python activate.py stage-b     # 等 injector 落盘 → 只读判定（自己会等到 240s）
python activate.py recover     # 独立用途：Vector 失效但 KSU 还在时，不重打靶，重新注入
python activate.py reset       # 清空 /data/adb 的模块与 ksud（真·全新机器；需当前有 root）
```

bash 等价物：`deploy/05-managers.sh`、`01-setup.sh`、`02-stage-a.sh`、`03-stage-b.sh`、`04-recover.sh`、`dev/reset-clean.sh`。

**段 A 期间手机可能软重启、adb 掉线 30–60 秒**（只在触发 boot 闸门 / SLA 安全闸而自动重启时发生；2026-12-04 干净设备实测整段 57 s 没掉线）。掉了是设计行为，不要重试、不要拔线；**没掉线不等于失败**，继续按判据看 `READY_FOR_B=1`。

> 日志里出现 `injector 进程数=0` 是 `ps -A` 只显示进程名（不显示参数）造成的假象，**不代表 injector 没起来**；成败只看段 B 的 `inject_result.txt` 和 `INJECT_OK`，不要据此手工重跑 injector（会二次 kill zygote）。

---

## 5. 成功判据（缺一不可）

段 A 的 `/data/local/tmp/post_prod2.out` 必须出现：

```
init_module OK
kernelsu <size> 0 - Live 0x... (O)    # size 随 ko 版本变化，v1.0.x 实测 454656；不要照抄旧值
zygiskd ready after 2s
zn-daemon detached after 1s (pid=... ppid=1)
READY_FOR_B=1
=== POST-A DONE ... ===
```

段 B 的 `/data/local/tmp/inject_result.txt` 必须四条全 >=3：

```
ss_so=3 ss_libz=3 zy_so=3 zy_libz=3
```

判据来源是 `grep -c zygisk_vector/zygisk /proc/<pid>/maps` 与 `grep -c libzygisk /proc/<pid>/maps`。
**不要**用 `znctl status` 的 `zygote_states`（与注入成败无关）、也**不要**用 `znctl dump-zn`（手工注入路径下恒为 0）。

界面复核（可选）：KernelSU-Next「工作中 · LKM (GKI1) · v3.4.2」；Vector「已激活 2.1 (3073) · API 101」，系统状态页 SELinux 策略「已加载」、系统框架「已注入」。

段 B 还要求 `inject_result.txt` 里的 `enforce=Enforcing`（`chk3.sh` 每次都打印，`03-stage-b.sh` 与 `ne5s.py` 已当硬判据）。

**Enforcing 生效后还要确认网络没被打断**（v1.0.2 起 ko 内置 `packet`/`netif`/`node`/`peer` 四类放行，正常 boot 不该断网）：

```bash
# Android 策略路由把 default 放在 table 1024，main 表里没有 default —— 只查 `ip route` 会取到空值
GW=$(adb shell 'ip route show table all 2>/dev/null | awk "/default via/{print $3; exit}"' | tr -d '\r')
[ -n "$GW" ] || echo 'WARN 网关没取到，用 192.168.1.1 兜底'
adb shell "ping -c2 -W2 ${GW:-192.168.1.1} | tail -2"   # 期望 0% packet loss（网关从设备路由取，别写死）
adb shell 'curl -s -o /dev/null -w "%{http_code}\n" http://223.5.5.5'  # 期望 404
adb shell 'curl -s -o /dev/null -w "%{http_code}\n" http://www.baidu.com'  # 期望 200
```

若 ping 100% loss，先 `adb shell su -c 'dmesg | grep -E "tclass=(packet|netif|node|peer)"'`：有拒绝说明用的是**旧 ko**（不含四类放行），重跑段 A 换新 ko；一条拒绝都没有却仍不通，再查 `setenforce 0` 是否立刻恢复（能恢复就是策略问题，按 docs/07 §4.22 排）。

**注入顺序是硬时序，`injector.sh` 已内置，不要手工调换**：先把 lspd 起在 `u:r:ksu:s0` 并占住 `serial` 服务 → 再 `kill zygote64`。
反了就永远 `Failed to get system server binder via serial, will retry in 1 second...`，Vector 显示「未注入 / SELinux 策略未加载」。

`injector.sh` 把 zn-daemon 从段 A 的 `u:r:system_server:s0` 重启进 `u:r:ksu:s0` 时，**自带最多 3 轮重试**（日志 `zn_start_try=N`、成功行 `zn_after=[pid] domain=u:r:ksu:s0 try=N`）。原因是 Zygisk Next 的自保护：刚被 `kill -9` 的 daemon，新实例第一次启动会重建 `disable`/`.abort_msg` 后静默退出，第二次才成功。看到第一轮失败不要重启整机，等它把 3 轮走完；3 轮全败才看 `/data/local/tmp/zn_a.log`。

### 5.1 取证命令（Git-Bash / MSYS 写法；PowerShell 见本节末）

> 本机是**纯 PowerShell**（没有 Git Bash）就直接跳到本节末的 PowerShell 段：`head`、`2>/dev/null` 在这里会被报错或解析成 `D:\dev\null`。

```bash
export MSYS2_ARG_CONV_EXCL='*'
ADB=adb                          # PATH 里没有 adb 就用包内自带：runtime/platform-tools/adb.exe

# 1) 内核模块是否加载
adb shell 'grep -i kernelsu /proc/modules'

# 2) 段 A 关键行（下面 3 条 + §5 还要求的 zygiskd/zn-daemon 两条）
adb shell 'grep -E "init_module OK|READY_FOR_B|POST-A DONE" /data/local/tmp/post_prod2.out'
adb shell 'grep -E "zygiskd ready|zn-daemon detached" /data/local/tmp/post_prod2.out'

# 3) 段 B 四判据（四个数字都必须 >= 3）
adb shell 'grep -E "ss_so|ss_libz|zy_so|zy_libz" /data/local/tmp/inject_result.txt'
```

不要写成 `adb shell cat /data/local/tmp/x` —— MSYS 会把 `/data/...` 改写成 Windows 路径；
要么像上面那样整段单引号包住，要么先 `export MSYS2_ARG_CONV_EXCL='*'`。

**纯 PowerShell 7（Windows 默认环境，没有 Git Bash）**——不需要 `MSYS2_ARG_CONV_EXCL`，用包内 adb，引号照抄：

```powershell
$ADB = ".\runtime\platform-tools\adb.exe"
& $ADB shell 'grep -i kernelsu /proc/modules'
& $ADB shell 'grep -E "init_module OK|READY_FOR_B|POST-A DONE" /data/local/tmp/post_prod2.out'
& $ADB shell 'grep -E "ss_so|ss_libz|zy_so|zy_libz" /data/local/tmp/inject_result.txt'
```

---

## 6. 失败矩阵（按出现频率）

| 现象 | 根因 | 处理 |
|---|---|---|
| `[SEN] 认不出自己的 task_struct ⇒ 一发不盲打`，`post_prod2.out` 不存在 | SLA 安全闸不开火（约 1/3 概率，属漏洞性质）；`CapEff` 全 0 | `adb reboot` 后重跑；`run-all.sh` 会自动重试 |
| `NOSLIDE` | 样本不足或两候选打平 | 重启重来，不要猜 slide |
| `--- [1] fixuts ---` 里 `fixuts_rc=1` / `init_module FAILED: Invalid argument (errno=22)` | **已知非致命**：`fixuts_dev.ko` 由 GhostLock 覆盖层代替，`uname -s` 已是 `Linux` | **不要处理、不要重启**。判据只看 `--- [2] KernelSU ---` 段的 `init_module OK` |
| `--- [2] KernelSU ---` 里 `init_module FAILED (errno=22)` | undefined 符号没解析全，`kptr_restrict` 不是 0（`resolved from kallsyms: x/174` 会说明） | 看 post 日志 `kptr_restrict=` 那行；`post.sh` 已自动置 0，若仍失败查 `fixuts` 是否占用了模块加载 |
| `zn_procs=0` 且 `/data/adb/zygisksu/.abort_msg` = `Module files corrupted` | 模块目录残留 KernelSU 的 `update` 待生效标记 | `rm -f /data/adb/modules/*/update`；`post.sh` 已自动清 |
| `nsdaemon_n=0` | zygiskd 落在非 root 域，或 Zygisk Next 自保护把模块 disable 了（`/data/adb/zygisksu/.abort_msg` + `/data/adb/modules/zygisksu/disable`） | `injector.sh` 段 [0] 已把 zn-daemon 重启进 `u:r:ksu:s0` 并清掉 disable/`.abort_msg`，且**内置 3 轮重试**（自保护导致第一次必失败）；失败看 `/data/local/tmp/zn_a.log` 与 `.abort_msg` 内容 |
| `zy_so=3` 但 `ss_so=0` | 顺序错：先 kill zygote 再起 lspd，system_server specialize 时 `serial` 还在 serial HAL 手里 | 跑 `bash deploy/04-recover.sh`（先起 lspd 占 serial、再 kill zygote）；仍失败则整机重启重跑段 A |
| `service list` 里 `serial` 一直是 `android.hardware.ISerialManager`、`ss_so=0` | HAL 在 lspd 之后重新注册，把 `serial` 抢了回去 | 重跑 `04-recover.sh`；只要 specialize 那一刻 `serial` 属于 lspd 就能注入（`injector.sh` 会先 `service list` 确认再 kill zygote） |
| 每起一次 lspd 就多一层 `/data/resource-cache` tmpfs，`idmap2d` 报 `Permission denied [/data/resource-cache]` → system_server 崩溃循环 | 模块原 `daemon` 脚本的 `mount tmpfs -t tmpfs /data/resource-cache` 在 toybox 下泄漏到全局 mount namespace | 已改用 `vector_daemon_nomount.sh`（不 mount、先 `cd` 模块目录）；手工修：`kill -9 $(pidof lspd)` + `umount -l /data/resource-cache` |
| lspd 日志 `Failed to load framework dex` / `ENOENT: framework/lspd.dex` | 按相对路径加载 dex，cwd 不是模块目录 | 启动包装必须 `cd /data/adb/modules/zygisk_vector`（`vector_daemon_nomount.sh` 已含） |
| 用了一阵后 Vector 突然失效（`ss_so=0 zy_so=0`，daemon/lspd 都没了，但 `kernelsu=1`） | system_server 崩溃 → zygote 重启 → processgroup 连带杀掉 daemon/lspd | **不用重新打靶**，`bash deploy/04-recover.sh`；脚本先清旧 `inject_result.txt`，zn-daemon 最多重试 3 轮，通常 30–90 秒出 `RECOVER DONE`（最坏约 2 分钟）；失败回执是 `=== RECOVER ABORT no_daemon ===`，看 `recover.out`/`zn_r.log` |
| `lspd` 起重了多个、Vector 显示「Dex 优化器包装 已崩溃」 | 多个 lspd 抢 dex2oat socket | 用 `pidof lspd` 逐个 `kill -9`（**不能用 `pkill lspd`**，comm 是 `main`），再 `04-recover.sh` |
| `adb install` 停在 `Performing Streamed Install` 数分钟不动，屏幕上是最上层「USB 已连接」+ 后台 vivo「应用安装 · 继续安装」 | vivo 对第三方 APK 强制确认页；`verifier_verify_adb_installs=0` 关不掉 | `05-managers.sh` 已自动点「取消」与「继续安装」（日志有「已点「继续安装」」），单次 14s；仍失败就手动点亮屏幕点一下 |
| `adb devices` 显示 `unauthorized`（脚本会先打印「📱 请在手机上授予 adb 权限」） | 手机的 USB 调试授权弹窗没点 | 让用户拿起手机勾「一律允许使用这台计算机进行调试」→「允许」；没弹窗就拔插线或开关一次「USB 调试」 |
| adb 完全找不到设备（`adb devices` 空，Windows 设备管理器里也没有 ADB Interface） | 驱动没装（老系统）/ 线或口坏 / 手机没开 USB 调试 | 先换线换口；Win10/11 用系统 inbox 驱动即可；仍不行双击 `runtime\drivers\vivo_usb_driver_2022.exe` 装官方整包，再 `adb kill-server && adb start-server` |
| `activate.cmd` 报「找不到 python」/「runtime\python 缺失」 | 解压不完整（runtime 被安全软件删了），或仓库里没跑过 `python deploy/dev/fetch-runtime.py` | Release 包重新解压；仓库里跑 `python deploy/dev/fetch-runtime.py` |
| `FATAL pull ips.txt 失败 ... cannot create file/directory` | 包被解压到含中文/空格的目录，老版用 `adb pull` 直接新建文件会被 adb 的 ANSI 路径坑（见 docs/07 §4.21） | 当前版 `ne5s.py` 已用 `dev_pull()` 先建空文件占位；若仍报，把包移到纯 ASCII 路径再跑 |
| adb 一直不回来 | system_server 崩溃循环，或真卡死 | 先等 90s；仍不回来按 §7 处理 |

---

## 7. 边界：哪些自动、哪些必须人工

| 情况 | 自动？ |
|---|---|
| 本 boot 已打靶 | ✅ `run-all.sh` 自动重启后重来 |
| SLA 安全闸不开火（约 1/3） | ✅ 自动 reboot 重试（每次约 2 分半） |
| 资产没推全 / 模块没装 / 注入失败 | ✅ 幂等重试 |
| vivo 安装确认页（「继续安装」） | ✅ `05-managers.sh` 自动点按；240s 超时重试 |
| **真卡死**（`pr.log` 停在「即将 punch」，USB 整条掉线） | ❌ **必须长按电源 10 秒**。脚本等 180s 会停下并提示 |
| 内核不匹配 | ❌ 直接拒绝 |
| 主力机 / 不允许重启 | ❌ 不要跑，本流程会主动 reboot |

判断「真卡死」：`adb devices` 空、`adb kill-server && start-server` 也不回来、且等满 90 秒。

---

## 8. 已排除、不要再试的方向

`hook_mode`（0 与 255 都失败）、`linker`（builtin 与 default 都失败）、`memory_type`、
KernelSU 内核侧 zygisk（ksunext 内核里没有 zygisk 注入代码）、Shizuku UserService（13.6 有 regression，
且软重启后必挂）、`znctl status` 的 `zygote_states`、`znctl dump-zn`、App 域直接 exec `su`
（App/zygote/init 的 mount ns 里都没有 `/system/bin/su`）。

---

## 9. 更深的文档

- `deploy/README.md` —— 入口参数、失败处理、实测记录（**先看这个**）
- `deploy/runtime/README.txt` —— 包内自带的 Python / adb / vivo 驱动来源与许可
- `docs/07-全链路流程.md` —— 段 A/段 B 时序、zygiskd 的域、判据纠正（排障深水区）
- `docs/03-GhostLock临时root.md` —— 漏洞原理、三个相、slide 求解
- `docs/04-KernelSU移植.md` —— struct module/task_struct 布局、CFI、direct hook、6 项 syscall hook

---

## 10. 不要做的事

- 不要尝试任何写分区、改启动链状态的操作（本项目只做内存利用与 `init_module`）
- 不要拆机短接或进恢复模式强刷（进不去，且可能变砖）
- 不要在同一次开机里重复打靶
- 不要在 app 里跑这套脚本（App 域看不到 `/system/bin/su`，mount namespace 不同）
- 不要把本流程跑在主力机上（会主动 reboot 多次）