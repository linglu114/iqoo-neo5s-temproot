# deploy —— 不依赖 App 的部署脚本

纯 **PC 端 Python + adb**。不装 App、不连 Shizuku、不要无线调试。
手机只当一个被 adb 驱动的设备，所有逻辑在电脑上跑。

> **自带依赖**：Release 包内带 `runtime/python/`（Python 3.12 embeddable）、`runtime/platform-tools/adb.exe`、
> `runtime/drivers/`（vivo 官方 ADB 驱动，仅老系统兜底）。目标机**不需要 Git、不需要装 Python、不需要 platform-tools**。
> 仓库里没有 `runtime/`（已 gitignore），跑一次 `python deploy/dev/fetch-runtime.py` 生成。

> 适用设备：iQOO Neo5S（V2154A / PD2154），内核 `5.4.281-qgki-g00caa393cdd5`。
> **适用范围写死在入口里**：只对 **iQOO Neo5S（`PD2154`）+ 固件 `PD2154_A_9.9.2` + 内核 `5.4.281-qgki-g00caa393cdd5`**。
> `ne5s.py` 的 `check_scope()` 在打靶前比对这三个值：型号或内核不符直接停；固件不符默认停（`ALLOW_OTHER_BUILD=1` 可放行）。
> 内核不匹配必须重做符号表——`ctrl.txt` 里的符号地址只对这一个内核成立。

---

## 0. 前置

| 项 | 要求 |
|---|---|
| 电脑（Release 包） | **什么都不用装**：包内自带 Python 3.12 与 adb（Win10/11 也用系统 inbox 的 ADB 驱动） |
| 电脑（git 仓库） | Python 3.8+（`python`/`py`/`python3` 任一）；adb 走 `ADB` 环境变量或 PATH，或先跑 `fetch-runtime.py` |
| 手机 | 开启 USB 调试、连上电脑、`adb devices` 能看到 |
| 资产 | 15 个文件（见 §3，含两个管理器 APK）：Release 包在 `<包根>/assets/`，仓库在 `ne5s-app/assets/`，脚本自动识别 |
| 状态 | 任意。**本 boot 已打过靶时脚本会自动重启**（一次开机一枪，不会硬来） |

```bash
export ADB=/path/to/adb        # 指定 adb（Release 包默认用包内自带的）
export SERIAL=xxxxxxxx        # 多设备时指定
python activate.py probe       # 先看一眼设备状态（只读）；没有 python 就用 ./runtime/python/python.exe
```

> 只有 `activate.cmd`/`activate.ps1` 会自动挑包内 python；直接敲 `python activate.py` 时用的是系统 python。
> Windows 上最省事：双击 `activate.cmd`。

---

## 0.1 交给 AI Agent：贴 skill 的路径就行（免安装）

包内自带 skill：**包根第一层的 `SKILL.md`**（仓库里在 `skill/iqoo-neo5s-temproot/SKILL.md`）。
**不需要安装、也不要复制到 `~/.dsh/skills/`**：

1. 文件管理器里右键包根的 `SKILL.md` →「复制文件路径」；
2. 粘贴给 Agent，附一句「按这个 skill 把手机部署好」；
3. Agent 按 SKILL.md 的 §0.0 确认包根（Release 包里 `SKILL.md` 就在包根第一层，仓库里则往上两级），再使用包内的 `deploy/` 与 `assets/`。

入口是「路径」而不是「安装」，所以包解压到哪个盘、哪一层、路径里有没有中文或空格都不影响
（含中文+空格的路径已实测：`activate.cmd`、`activate.py`、资产自动识别全部正常）。

包根另有 `AGENTS.md`：如果 Agent 的工作目录就是包根，它会自动读到这个文件并被指到 SKILL.md，连路径都不用贴。

三条入口各管一段：人 → `activate.cmd`；Agent（贴了路径）→ SKILL.md；Agent（工作目录=包根）→ AGENTS.md。

> 包内 `runtime/` 是「自带依赖」：`runtime/python`（3.12 embeddable）、`runtime/platform-tools`（adb 37.0.3）、
> `runtime/drivers`（vivo 官方 ADB 驱动，仅老系统兜底）。所以**目标机器不需要 Git Bash，也不需要装 Python 或 adb**。

---

## 1. 一键（Windows 用户看这里）

| 方式 | 命令 |
|---|---|
| 双击 | 包根 `activate.cmd` |
| cmd | `cd /d D:\...\neo5s-temproot-v0.1` 然后 `activate.cmd`（可带参数 `activate.cmd --fresh`） |
| PowerShell | `cd D:\...\neo5s-temproot-v0.1; .\activate.ps1`；被执行策略拦就用 `powershell -ExecutionPolicy Bypass -File .\activate.ps1` |

入口做的事：找包内 `runtime\python\python.exe` → 找包内 `runtime\platform-tools\adb.exe` → `activate.py all`。
不需要 Git / Python / platform-tools。



**Windows 上不需要 Git Bash、不需要装 Python**：

```bat
activate.cmd                 :: 包根下，直接双击或在 cmd 里运行
activate.cmd --retry=1
activate.cmd --fresh
```

```powershell
.\activate.ps1               # PowerShell（7 优先，5.1 也能跑）
.\activate.ps1 --retry=1
```

两个入口的逻辑一样：先找**包内** `runtime\python\python.exe`（仓库布局则找 `deploy\runtime\...`），
找不到才退 `NEO5S_PYTHON` → `py` → `python`，都没有才提示「runtime 缺失，重新解压」。
随后把参数原样交给 `activate.py`（= `deploy/ne5s.py all`）。

**任何有 Python 的环境**（Linux / macOS / Git Bash / cmd）都等价：

```bash
cd <包根或仓库根>
python activate.py                     # 默认最多重试 3 次（= all）
python activate.py all --retry=1        # 只试 1 次（快速验环境）
python activate.py all --reboot         # 强制先重启一次
python activate.py all --fresh          # 先清掉 /data/adb 的模块（真·全新，需当前有 root）
python activate.py all --no-probe       # 跳过 probe
python activate.py all --no-managers    # 不装两个管理器 APK
```

**bash 兼容入口**（行为一致，旧脚本仍在）：`bash deploy/run-all.sh [同样的参数]`。

它会依次做：探测 → **预检**（内核版本 / `perf_event_paranoid=-1` / 15 个资产）→ **boot 闸门** → **安装两个管理器 APK** → 投放资产 → 段 A → 等 adb 恢复 → 段 B。

管理器装不上**不阻塞** root 与注入（只告警）；补装：`python activate.py managers`（已装会跳过，`--force` 重装）。

失败会自动 `reboot` 重试（打靶有约 1/3 概率被 SLA 安全闸拦下，属漏洞利用本身的性质）。每次尝试的完整日志落在 `deploy/.work/run_<时间戳>/`。

两处体验细节：

- **手机没授权 adb 时会明确提示**：`adb devices` 状态是 `unauthorized` 时，脚本会打印「📱 请在手机上授予 adb 权限」并给出勾「一律允许」→「允许」的步骤，然后继续等；授权完成自动往下跑。
- **跑完窗口不会一闪而过**：`activate.cmd` 与 `activate.ps1` 结束时都会打印「请按任意键退出」并停住（cmd 用 `pause`，ps1 用 `ReadKey`/`Read-Host`）。自动化调用（CI、脚本串联）请先 `set NEO5S_NO_PAUSE=1`，否则会卡在等待按键；`python activate.py` 不受影响。

### 固化的边界（哪些能自动、哪些必须人工）

| 情况 | 是否自动 | 说明 |
|---|---|---|
| 本 boot 已打过靶 | ✅ 自动重启后重来 | 同 boot 二次打靶会卡死，脚本拒绝硬打 |
| 打靶被 SLA 安全闸拦下（`认不出自己的 task_struct`） | ✅ 自动重启重试 | 约 1/3 概率，每次重试约 2 分半 |
| 资产没推全 / 模块没装 | ✅ 自动重试 | `01` / `post.sh [2.5]` 都是幂等 |
| Vector 注入失败（`ss_so=0`） | ✅ 自动重启重试 | 段 B 判定不过就重来 |
| **真卡死**（`pr.log` 停在「即将 punch」，USB 整条掉线） | ❌ 必须人工 | 脚本等 180s 等不到设备会停下并提示长按电源 10 秒 |
| 内核不匹配 | ❌ 直接拒绝 | `ctrl.txt` 的符号地址只对 `5.4.281-qgki-g00caa393cdd5` 成立 |
| 非备用机 / 不允许重启 | ❌ 需人工 | 本流程会主动 reboot，别在主力机上跑 |

## 2. 分步（推荐，失败好定位）

```bash
python activate.py managers    # 安装两个管理器 APK（幂等；已装就跳过）
python activate.py setup       # 投放 13 个打靶资产到 /data/local/tmp 并校验大小（两个 APK 不推送）
python activate.py stage-a     # 采样 → 求 slide → 打靶 → KSU → 装模块 → zygiskd → injector → kill zygote
python activate.py stage-b     # 等 injector 落盘 → 只读判定
python activate.py recover     # 仅在 Vector 失效但 KSU 还在时用：不重打靶，重新注入
python activate.py reset       # 清空 /data/adb 的模块与 ksud（真·全新机器；需当前有 root）
```

bash 等价物：`deploy/05-managers.sh`、`01-setup.sh`、`02-stage-a.sh`、`03-stage-b.sh`、`04-recover.sh`、`dev/reset-clean.sh`。

**段 A 之后手机会软重启几次、adb 会掉线 30–60 秒，App 会退出——都是设计行为。**

---

## 3. 资产（不进 git）

| 文件 | 来源 |
|---|---|
| `perfips`、`pr`、`absmod` | 编译：`ghostlock/build_all.sh`（见 docs/03） |
| `kernelsu_prod.ko`、`fixuts_dev.ko` | 编译：`ksu-build/`（见 docs/04，需 WSL + clang11 + LTO + CFI） |
| `post.sh`、`injector.sh`、`chk3.sh`、`ctrl.txt` | 本仓库文本，直接从 `ne5s-app/assets/` 取 |
| `ksu-manager.apk`（16,682,167 B）、`vector-manager.apk`（3,140,174 B） | 管理器 APK，只在本机用于 `adb install`，**不推设备** |
| `ksud`、`meta-overlayfs.zip`、`zygisknext.zip`、`v21.zip` | 首次部署用（见下）。`v21.zip` 里的 `daemon.apk` 已换成打过 dex2oat 补丁的版本（3,293,384 B，`sha256` 已同步） |

> **全新机器第一次跑会自动装模块**：`post.sh` 的 `[2.5]` 段会 `cp ksud` → `ksud module install` 三个 zip
> → 手动把 `modules_update/<id>` 合并进 `modules/<id>`。已装的会自动跳过（幂等），所以日常开机重跑不会重复装。

`deploy/lib.sh` 与 `deploy/ne5s.py` 都自动在两个位置里找：`<root>/assets/`（Release 包）与 `<root>/ne5s-app/assets/`（仓库）。
资产放在别处时才需要 `ASSET_DIR=/other/path`。

### 3.1 自带的 runtime（同样不进 git）

| 目录 | 内容 | 体积 |
|---|---|---|
| `runtime/python/` | Python 3.12.10 embeddable；`python312._pth` 里已加 `..\..\deploy` 与 `..\..\` | ~11 MB |
| `runtime/platform-tools/` | `adb.exe` 37.0.3 + `AdbWinApi.dll` + `AdbWinUsbApi.dll` | ~8.9 MB |
| `runtime/drivers/` | vivo 官方 USB 驱动**整包** `vivo_usb_driver_2022.exe`（含 ADB/fastboot/9008/MTK） | 18.9 MB |

重建：`python deploy/dev/fetch-runtime.py`（幂等，打印 `RUNTIME_OK`）。仓库里没有 runtime 时，
`python activate.py` 会自动退回系统 python；`activate.cmd` 会报「runtime\python 缺失 = 解压不完整」。

**Win10/11 不需要装驱动**：`C:\Windows\INF\winusb.inf` 里已有 `USB\Class_ff&SubClass_42&Prot_01` 的 inbox 绑定，
手机 ADB Interface（`USB\VID_2D95&PID_6013&MI_02`）实测就绑在 `winusb.inf` 上，本机 `pnputil /enum-drivers` 里 vivo 驱动数为 0。
官方包里的 `android_winusb.inf` 只覆盖 PID 6001/6003/6005/6007/6009/600B/600D/6FFB，**不含 6013**，对本机 ADB 也无用。

包内两份驱动：

| 文件 | 内容 | 什么时候用 |
|---|---|---|
| `runtime\drivers\vivo_usb_driver_2022.exe` | vivo 官方整包 18.9 MB（2022-07-11，Inno Setup） | 老系统（Win7/8）、驱动被改坏、要进 **Qualcomm 9008**（`qcser.inf` 含 `PID_9008`）、fastboot、MTK。双击装。外壳未签名，内含 .inf/.cat 为 vivo 签名 |
| `runtime\drivers\vivo_usb_driver_2022.exe` | vivo 官方整包 18.9 MB | 老系统、驱动被改坏、要进 9008 / fastboot 时双击装 |

来源：vivo 降级助手里的 `vivo_usb_driver.exe`，用 `innoextract -s -e -d dre` 解包，路径
`dre/app/SmartPhoneDriver/WindowsNew/{both_adb_infs,qcom_fre_win10,...}`；整棵驱动树 37.6 MB / 227 文件。

---

## 4. 成功判据

段 A 的 `/data/local/tmp/post_prod2.out`：

```
--- [2] KernelSU ---
resolved from kallsyms: 174/174
calling init_module len=409176 unbound=0
init_module OK
kernelsu 438272 0 - Live 0x... (O)
--- [3] zygiskd ---
zygiskd ready after 2s
zn_procs=1
--- [4] 等 zn-daemon detach ---
zn-daemon detached after 1s (pid=... ppid=1)
READY_FOR_B=1
=== POST-A DONE ...（未 kill zygote，交给 injector）===
```

段 B 的 `/data/local/tmp/inject_result.txt`：

```
ss=<pid> zygote64=<pid> lspd=<pid> zn=1 nsdaemon=2
ss_so=3 ss_libz=3 zy_so=3 zy_libz=3
```

`ss_so >= 3` 且 `ss_libz >= 3` 就是**注入成功**（`grep -c 'zygisk_vector/zygisk' /proc/<system_server>/maps`）。

最终界面：KernelSU-Next「工作中 · LKM (GKI1) · v3.4.2」；Vector「已激活 2.1 (3073) · API 101」。

### 4.0 直接可复制的取证命令（Windows/MSYS）

```bash
export MSYS2_ARG_CONV_EXCL='*'
adb shell 'grep -i kernelsu /proc/modules'
adb shell 'grep -E "init_module OK|READY_FOR_B|POST-A DONE" /data/local/tmp/post_prod2.out'
adb shell 'grep -E "ss_so|ss_libz|zy_so|zy_libz" /data/local/tmp/inject_result.txt'
```

不这样写的话，MSYS 会把 `/data/local/tmp/...` 改写成 Windows 路径，报 `No such file or directory`。

### 4.1 实测记录（2026-12-02 07:09–07:10，boot `e5503b26`，`run-all.sh` 一键全绿）

```
[07:09:48] zn-daemon detached after 1s (pid=14042 ppid=1)
[07:09:53] READY_FOR_B=1
           === injector start ===  who=uid=2000(shell) ... u:r:shell:s0  root_direct=0
           [1] kill zygote64   before=[1047]
           [2] nsdaemon ready after 1s (n=2)
           [3] lspd_after_start=14335
               INJECT_OK ss=14253 so=3 libz=3 after 2s
[07:10:19] ss=14253 zygote64=14119 lspd=14335 zn=1 nsdaemon=2
           ss_so=3 ss_libz=3 zy_so=3 zy_libz=3
           Framework Version: 2.1 / Version Code: 3073 / Enabled Modules: 1
           VectorZygiskBridge: action=SEND_BINDER, callerUid=0 / binder linked.
[07:10:20] 🎉 全流程成功：临时 root + KernelSU + Vector 已就绪
```

> `injector 进程数=0` 那行**不是判据**（injector 的进程名是 `sh`）；只认 `inject_result.txt` 的 `ss_so`。

---

## 5. 失败处理

| 现象 | 原因 | 处理 |
|---|---|---|
| `NOSLIDE` | 样本不足 / 两个候选打平 | **不要猜**，整机重启重来 |
| `--- [1] fixuts ---` 段 `init_module FAILED (errno=22)` / `fixuts_rc=1` | **已知非致命**（uname 已由 GhostLock 覆盖层修好） | 不处理；判据只看 `--- [2] KernelSU ---` 的 `init_module OK` |
| `--- [2] KernelSU ---` 段 `init_module FAILED (errno=22)` | 符号没解析全（`kptr_restrict` 被 GhostLock 改回或没改成 0） | 看 `post_prod2.out` 里 `kptr_restrict=` 行 |
| `nsdaemon_n=0` | zygiskd 落在 shell 域（权限不足） | 段 A 里 daemon 必须 `runcon u:r:system_server:s0` |
| `zn_procs=0` 且 `.abort_msg = ❌ Module files corrupted` | 模块目录残留 KernelSU 的 `update` 待生效标记，zygiskd 判定 pending 后 abort（文件其实没坏） | `rm -f /data/adb/modules/*/update`；已内置到 post.sh 的 `install_mod()` |
| 段 B `ss_so=0` 但 `zy_so=3` | lspd 没抢到 serial / 二次重启没发生 | 先跑 `04-recover.sh`；仍失败再整机重启重跑段 A |
| **用了一段时间后 Vector 突然失效**（`ss_so=0 zy_so=0`，`zn-daemon`/`lspd` 都没了，但 `kernelsu=1`） | system_server 崩溃 → zygote 重启 → processgroup 清理把 daemon 连带杀掉 | **不用重新打靶**，跑 `bash deploy/04-recover.sh`（实测 30–90 秒恢复） |
| `adb install` 停在 `Performing Streamed Install` 数分钟，屏幕最上层是「USB 已连接」、后台是 vivo「应用安装 · 继续安装」 | vivo 对第三方 APK 强制确认页（`verifier_verify_adb_installs=0` 关不掉） | `05-managers.sh` 已自动点「取消」与「继续安装」（日志有「已点「继续安装」」，单次 14s）；仍失败就手动点亮屏幕点一下 |
| `adb devices` 显示 `unauthorized`（脚本会先打印「📱 请在手机上授予 adb 权限」） | 手机的 USB 调试授权弹窗还没点 | 拿起手机勾「一律允许使用这台计算机进行调试」→ 点「允许」；没看到弹窗就拔插一次数据线，或关掉再打开「USB 调试」 |
| `adb devices` 完全空、设备管理器里也没有 ADB Interface | 驱动（老系统）/ 线 / USB 调试没开 | 换线换口；仍不行双击 `runtime\drivers\vivo_usb_driver_2022.exe` 装官方整包，再 `adb kill-server && start-server` |
| `activate.cmd` 报「找不到 python」/「runtime\python 缺失」 | 解压不完整（杀软删了 runtime），或仓库没生成 runtime | Release 包重新解压；仓库跑 `python deploy/dev/fetch-runtime.py` |
| `pull ips.txt` 报 `cannot create file/directory` | 中文/空格路径 + adb 新建文件的 ANSI 坑（docs/07 §4.21） | 当前 `dev_pull()` 已规避；老包请更新 |
| 段 A 后 adb 一直不回来 | system_server 崩溃循环 | `adb reboot` 后从 01 重来 |

更完整的机制说明见 `docs/07-全链路流程.md`（§4.3 zygiskd 域、§4.5 注入时序、§4.6 判据纠正、§4.8 崩溃导致注入丢失与恢复）。

> **稳定性提醒**：Vector 注入 system_server 之后，ss 会变得脆弱——一次 ss 崩溃就会触发 zygote 重启，
> 注入全丢（daemon/lspd 被 processgroup 连带清掉）。这是这套方案的固有代价，不是脚本 bug。
> 恢复不需要重新打靶，跑 `04-recover.sh` 即可。

---

## 6. 与 App 方案的关系

`deploy/` 与 `ne5s-app/`（Shizuku + 手机端一键）**共用同一套设备端脚本**：

- 段 A：`post.sh`
- 延迟注入：`injector.sh`（双写 `/data/local/tmp/inject_result.txt` 与 App 私有目录）
- 自检：`chk3.sh`

所以两条路的行为与判据完全一致，只是「谁在下命令」不同。

---

## 7. 硬约束

1. **不刷写任何分区**。BL 锁定 + RPMB 权威锁，写错即不可逆变砖。
2. 临时 root **重启即失效**，每次开机都要重跑。
3. 只用内存里的漏洞利用与 `init_module`，只在 `/data` 留普通文件。

## 实测记录（2026-12-02，iQOO Neo5S PD2154A / 9.9.2 / 5.4.281-qgki-g00caa393cdd5）

| 场景 | 结果 | 耗时 |
|---|---|---|
| 真·全新机器（清空 `/data/adb` 后，13 个资产全推 + 3 个模块真装） | ✅ | 73 s |
| 模块已装（幂等路径，资产 13 个全 skip） | ✅ | 58 s |
| reboot 后连跑 3 轮 | ✅ ✅ ✅ | 各 2m17s–2m20s |
| **Windows `activate.cmd`（解压包内，从 cmd 拉起）** | ✅ | 2m20s |
| 无上下文子代理 + skill（旧包，需手动 `ASSET_DIR=./assets`） | ✅ | 1m12s |
| **修复后 Release 包内直接 `bash deploy/run-all.sh`（不设 `ASSET_DIR`）** | ✅ | 2m16s |
| **`--fresh`：清空 `/data/adb` 的模块 + 自动重启 + 装两个管理器 + 三模块首次安装 + 注入** | ✅ | 3m00s |
| 管理器单独安装（16.7 MB + 3.1 MB，第一次跑） | ✅ | 12 s |
| 管理器重复安装（幂等，两行「已安装…跳过」） | ✅ | 1 s |
| **无人值守 Release 包全流程（先 `adb uninstall org.matrix.vector.manager`，05 自动点「继续安装」把管理器装回）** | ✅ | 2m29s |
| **Python 线 + 包内 runtime：干净设备（四 App 全卸、`/data/adb` 已清）`./deploy/runtime/python/python.exe activate.py all --retry=2`** | ✅ | 2m21s |
| **★ 最严格的一次：Release 包解压到 `中文 空格 测试` 目录 + 纯净 PATH（只留 `C:\Windows\System32`，没 Git 没 Python）+ `activate.cmd --retry=1`** | ✅ | **1m09s** |
| **收窄版（单机型 `check_scope` 硬闸 + 76.8 MB 包）从仓库根跑 `activate.py all --retry=1`** | ✅ | 2m17s |

Windows 入口那次（13:48:44 → 13:51:04）：解压包里的 `activate.cmd` 自己找到 Git Bash → 走 `activate.sh` →
因为本 boot 已打过靶自动重启 → 第 1 次尝试就全绿（`kernelsu=1` / `zygote64: so=3 libz=3` / `system_server: so=3 libz=3`）。
`activate.ps1` 走同一条链路（已单独验证 `-h` 与参数透传）。

修复 `update` 标记问题（见 `docs/07` §4.14）之后，**连续 10 次全流程成功（10/10）**：1 次真·全新机器、1 次幂等路径、8 次 reboot 连跑。8 个 reboot 轮次的 KASLR `SLIDE` 全部不同（证明每次都是新 boot 新打靶），没有一轮命中 SLA 安全闸或 pr 卡死。

无人值守那次（18:52:57 → 18:55:26）：包内 `bash deploy/run-all.sh --retry=1 --no-probe`，全程无人工点击——
`18:53:52` 自动重启完成 → `18:54:01` 装管理器（Vector 管理器被卸载过）→ `18:54:16` 自动点「继续安装」→ `18:54:24` 装好 →
`18:54:48` SLIDE → `18:55:01` POST-A DONE → `18:55:20` INJECT_OK → `18:55:26` 全绿。

单轮 2m20s–2m30s；打靶本身的概率性失败（约 1/3 的「SLA 认不出自己 task_struct ⇒ 不开火」，见 `docs/07` §4.17）只需重跑，脚本会快速失败而不是白等 900s。

单轮 2m20s 的构成：reboot+boot 45–50s，采样 18s，打靶 + `POST-A DONE` 13–14s，injector 3–6s，03 判定 2s。