# iQOO Neo5S 临时 Root · KernelSU · Xposed

> 在 **不刷写任何分区** 的 iQOO Neo5S 上，用内核漏洞拿到临时 root，
> 以 `init_module` 加载自编译的 KernelSU-Next 模块让官方管理器接管，再注入 Vector（Xposed）框架。
> 重启即还原，属于「每次开机重来一遍」的方案。

![License](https://img.shields.io/badge/license-GPL--3.0-blue)
![Platform](https://img.shields.io/badge/Android-14%20%2F%20kernel%205.4.281--qgki-green)
![Status](https://img.shields.io/badge/verified-PC%20%26%20App-brightgreen)

---

## 免责声明

**本项目仅用于自有设备的安全研究与学习。使用前请确认你已理解并接受以下全部内容。**

- 只允许内存中的漏洞利用、`init_module`、`/data` 下普通文件读写；**任何刷写分区的操作都会导致不可恢复的变砖**（分区带 secureboot 与 RPMB 校验，写错即报废）。
- 打靶窗口期内 SELinux 会被打成 Permissive（部署结束自动 `setenforce 1` 恢复 Enforcing，见 `docs/07` §4.24）；请勿在存有敏感数据的日常主力机上使用。
- 漏洞利用存在**硬复位 / 卡死 / 变砖**风险；同一 boot 内重复打靶会直接卡死，只能长按电源。
- 不同固件 / 内核版本行为可能完全不同，照搬可能损坏设备；本项目只对下表这一套组合做过验证。
- 本项目不收集任何数据，不含遥测，不联网回传。
- 作者不对任何设备损坏、数据丢失或法律风险负责；**风险自负**。

---

## 给 AI Agent 的快速提示词

把下面这段连同仓库路径一起发给 Agent（或直接贴 `skill/neo5s-project-map/SKILL.md` 的路径）：

```text
你是接手 iQOO Neo5S 临时 root 项目的 Agent。先建立项目地图再动手：

1. 读 skill/neo5s-project-map/SKILL.md（项目结构 skill：每个目录是什么、哪些是入口、哪些是历史存档）。
   如果读不到，用 git ls-files + README 的「项目结构」表自行建立，并补读 AGENTS.md、docs/07-全链路流程.md。
2. 三条铁律：不刷写任何分区；同一 boot 只打一枪；内核必须正好是 5.4.281-qgki-g00caa393cdd5。
3. 部署只走 deploy/ne5s.py（python deploy/ne5s.py all）或 Release 包的 activate.cmd，
   不要自己拼 adb 命令，也不要改 ghostlock/ 里的打靶参数（pr 的参数是按这台机器的内核校准的）。
4. 判据只认：/proc/modules 里有 kernelsu … Live，以及 ss_so=3 ss_libz=3。
   zygote_states、znctl dump-zn、hook_mode 这些输出在本方案里不可信，别拿来下结论。
5. 失败先查 deploy/README.md 的失败处理表；真卡死只能长按电源 10 秒，不要连打第二枪。
6. 设备端脚本都在 /data/local/tmp/*.sh，日志在同目录 *.out 与 /data/local/tmp/pr.log。
```

> 项目结构 skill 就在 `skill/neo5s-project-map/SKILL.md`；万一读不到，再用 AGENTS.md + docs/07 兜底。

---

## 简介

### 从哪来的

本项目建立在 **[bxffhss/iqoo-z6-temp-root](https://github.com/bxffhss/iqoo-z6-temp-root)**（MIT）之上。
那是一个 iQOO Z6（V2220A / SM7325 / 5.4.281-qgki）的临时 root 研究；Neo5S 与它**同平台、同内核版本**，
vivo 对两者使用同一份 GKI 布局 —— 这是本移植成立的前提。

直接复用的部分：

- GhostLock 打靶程序 `cm57/pr.c`（**未改源码**，靠命令行参数驱动；三个相：punch / SELinux / hijack cred）
- 用外部 `.ko` 走 `init_module` 让官方 KernelSU 管理器接管，而不是刷 boot 的思路

本项目新增的部分：

- Neo5S 的符号与结构体校准（9 个正对照窗口解 KASLR slide；`struct module` / `task_struct` 的设备布局）
- 用设备同版本 clang11 + LTO + CFI 重编 KernelSU-Next v3.4.2，打 11 类 5.4 兼容补丁（`ghostlock/patch_*.py`）
- Zygisk Next + Vector 的注入时序（等 `zn-nsdaemon` → 起 lspd 顶替 `serial` → system_server 二次重启时 specialize）
- 两段式自动化：`deploy/ne5s.py`（PC 一条命令）与 `ne5s-app/`（手机 + Shizuku，不用电脑）

### 用到的漏洞

**CVE-2026-43499（GhostLock）** —— `rtmutex` 的 use-after-free：
`futex_requeue()` 在 PI 链回滚时调用 `remove_waiter()`，后者用 `current` 而不是 `waiter->task` 清理
`pi_blocked_on`，留下悬垂指针。影响 Linux 2.6.39 – 6.1.174；本机 5.4.281 在范围内且未打补丁。

利用分三道相：相 0 punch 泄漏内核指针并得到 KASLR 基线；相 1 把 `selinux_state.enforce` 写 0；
相 3 把指定子进程的 `task->cred` 换成 `init_cred`（`uid=0` + 全 caps + Seccomp 0）。

### 适用范围（严格）

> 只对下表这套组合验证过。换机型、换固件、换内核都**不要**直接跑：
> 打靶依赖的符号地址与 slide 窗口只对这一个内核成立，跑错就是瞎猜。

| 项 | 值 |
|---|---|
| 机型 | iQOO Neo5S（`V2154A` / `PD2154`） |
| 固件 | `PD2154_A_9.9.2`（OriginOS 14.1 / Android 14） |
| 内核 | `5.4.281-qgki-g00caa393cdd5`（vivo GKI，clang 11 + LTO + CFI） |
| BootLoader | locked（`ro.boot.flash.locked=1`、`securebootkeyver=4`、`rpmb_status=1`） |
| 已验证 | PC 端一条命令连续 **10/10** 次成功（含 8 轮不同 boot）；App 端手机自助全流程；清空 `/data/adb` 的全新机器从零跑通 |

部署脚本带硬闸：内核不匹配直接拒绝；固件不匹配要显式 `ALLOW_OTHER_BUILD=1` 才放行。

---

## 使用方法

### 前置

- Windows 10/11（Release 包自带 Python 3 与 adb，不需要装 Git / Python / platform-tools）
- 手机解锁屏幕、打开「USB 调试」；首次连接时在手机上点「允许」
- 手机内核必须是 `5.4.281-qgki-g00caa393cdd5`

### 方式 A：PC 端（推荐）

下载 Release 包解压，**双击 `activate.cmd`**：

```bat
activate.cmd                  :: 默认最多重试 3 次
activate.cmd --retry=1        :: 只试 1 次
activate.cmd --fresh          :: 先清空 /data/adb 的模块（真·全新，需当前有 root）
```

```powershell
.\activate.ps1                 # PowerShell；被策略拦住就加 -ExecutionPolicy Bypass
```

从仓库直接跑（需要 Python 3 与 adb 在 PATH 里）：

```bash
python deploy/ne5s.py all      # 预检 → boot 闸门 → 段 A → 段 B，失败自动重启重试
python deploy/ne5s.py probe    # 只读：内核 / 锁状态 / 本 boot 是否已打过靶 / 资产是否齐
python deploy/ne5s.py recover  # Vector 失效但 KSU 还在时重建注入（不重打靶）
python deploy/ne5s.py reset    # 清空 /data/adb（真·全新机器）
```

正常耗时 2–3 分钟。脚本会自动处理「本 boot 已打过靶 → 先重启」和「SLA 安全闸拦下 → 重启重试」。

### 方式 B：手机端（App + Shizuku）

`ne5s-app/` 是配套的 Neo5S Toolbox，内置全部资产。用 Shizuku（无线调试启动）把 App 提权到 shell 域，
之后点按钮即可在手机上完成同一套流程，**不需要电脑**。

1. 装 Shizuku（必须 **13.5.4**）→ 开发者选项开「无线调试」→ 配对 → 回 Shizuku 点「启动」
2. 装 Toolbox，点「4 检查 Shizuku」，弹窗选「始终允许」
3. 点「6 段 A」，等 2–3 分钟（App 会自己退出，属正常）
4. 重开 Toolbox，点「7 段 B」，看到 `ss_so=3 ss_libz=3` 即成功
5. 每次重启手机后重复 1、3、4；若只是 Vector 掉了（KSU 还在），点「8 崩溃后修复」

构建与九个按钮的细节见 [docs/08-App构建与使用](docs/08-App构建与使用.md)。

### 成功判据（只认这三条）

| 阶段 | 判据 | 在哪看 |
|---|---|---|
| 打靶成功 | `[KID>out] uid=0(root)` | `/data/local/tmp/pr.log` |
| KSU 常驻 | `kernelsu ... Live` | `cat /proc/modules` |
| Vector 生效 | `ss_so=3 ss_libz=3` | `/data/local/tmp/inject_result.txt` |

`ss_so` = `grep -c 'zygisk_vector/zygisk' /proc/$(pidof system_server)/maps`，必须 ≥ 3。

### 已知限制

- **临时 root 重启即失效**：KSU 是 LKM，重启后模块文件还在但需要重新 `init_module`。
- **一次开机只发一枪**：同一 boot 内第二次打靶会卡死；脚本有 boot 闸门，会先自动重启。
- **打靶后 framework 会软重启**：`system_server` 重启、Shizuku server 被杀，属正常；App 方案需回 Shizuku 重新点「启动」。
- **SELinux 短暂变 Permissive**：打靶窗口期内必然如此，部署结束时 injector 会恢复 Enforcing（`docs/07` §4.24）；窗口期内部分安全应用仍可能短暂报警。
- **没有现成的社区模块**：社区只有 PD2055 / 4.19 的 KernelSU 模块，与本机 `5.4.281-qgki` 不通用，必须按 [docs/04](docs/04-KernelSU移植.md) 自己编译。

---

## 项目结构

```
IQOO-Neo5S/
├── deploy/        PC 端部署（ne5s.py、bash 脚本、Release 打包工具、运行时）
├── skill/         Agent 手册：iqoo-neo5s-temproot（怎么部署）、neo5s-project-map（本仓地图）
├── ne5s-app/      Android App（Toolbox）+ Shizuku 路线
├── ghostlock/     GhostLock 利用链：pr.c / perfips.c / slide 求解 / 设备端脚本
├── ksu-build/     内核模块构建配置（KSU-Next 移植补丁、设备 config）
├── docs/          技术文档：原理、时序、每次踩坑的取证
├── research/      前期调研：设备资料与方案评估
└── loaders/       Qualcomm firehose（备用，未使用）
```

`skill/neo5s-project-map` 只随仓库分发，不进 Release 包（包内只有部署用的 `SKILL.md`）。

二进制资产（`perfips` / `pr` / `absmod` / `*.ko` / 模块 zip / 管理器 APK）不进 git，Release 包内已附带；
从源码重建见 [docs/03](docs/03-GhostLock临时root.md)、[docs/04](docs/04-KernelSU移植.md)、[docs/06](docs/06-Xposed框架.md)。

文档索引：

| 文档 | 内容 |
|---|---|
| [docs/01-设备与系统](docs/01-设备与系统.md) | 设备事实、分区、ABI、锁状态 |
| [docs/02-路线演进](docs/02-路线演进.md) | 早期方案评估与决策过程（历史记录） |
| [docs/03-GhostLock临时root](docs/03-GhostLock临时root.md) | 漏洞原理、slide 求解、打靶参数 |
| [docs/04-KernelSU移植](docs/04-KernelSU移植.md) | 布局推导、CFI、direct hook |
| [docs/06-Xposed框架](docs/06-Xposed框架.md) | Zygisk Next、Vector 版本横评、dex2oat 修复 |
| [docs/07-全链路流程](docs/07-全链路流程.md) | 端到端时序、判据纠正、每次踩坑的取证 |
| [docs/08-App构建与使用](docs/08-App构建与使用.md) | App 路线：构建、九个按钮、常见问题 |
| [deploy/README](deploy/README.md) | 部署参数、失败处理表、实测记录 |

---

## Issue 说明

**有问题请优先交给 AI Agent。** 把本文顶部的「给 AI Agent 的快速提示词」连同仓库路径丢给任意能读代码的 agent，让它先按 skill 与 [docs/07](docs/07-全链路流程.md) 自助排查——绝大多数问题（缺资产、一次开机一枪、模块顺序、注入时序）它都能自己定位，比等回复快得多。

**人肉 issue 随缘看，不保证响应。** 确实要提，请先做三件事：

1. 读 [docs/07-全链路流程](docs/07-全链路流程.md) 的排障章节。
2. 跑 `python deploy/ne5s.py probe`，把输出贴上来（去掉序列号）。
3. 贴上 `deploy/.work/run_*/` 里对应的日志，或设备端 `/data/local/tmp/*.out`。

以下类型大概率不会回复：

- 其它机型 / 其它固件能不能用（答案是不能，本项目只针对这一套组合）
- 「求通用 root 教程」或「我另一台手机怎么搞」（本项目只对上面这一套固定组合负责）
- 刷机变砖求助（本项目不刷写分区；刷机导致的问题请找售后）

---

## 引用

| 项目 | 用途 | 协议 |
|---|---|---|
| [bxffhss/iqoo-z6-temp-root](https://github.com/bxffhss/iqoo-z6-temp-root) | **基础项目**：GhostLock 打靶程序与外部 .ko 思路 | MIT |
| [YuKongA/ghostlock-app](https://github.com/YuKongA/ghostlock-app) | GhostLock 的 App 形态（profile 机制参考） | Apache-2.0 |
| [rifsxd/KernelSU-Next](https://github.com/rifsxd/KernelSU-Next) | KernelSU 内核模块与管理器 | GPL-3.0 |
| [Dr-TSNG/ZygiskNext](https://github.com/Dr-TSNG/ZygiskNext) | Zygisk 注入（二进制随包分发） | 见上游 README（v4-0.9.2 起保留所有权利） |
| [JingMatrix/Vector](https://github.com/JingMatrix/Vector) | Xposed 框架（LSPosed 分支） | GPL-3.0 |
| [KernelSU-Next/meta-overlayfs](https://github.com/KernelSU-Next/meta-overlayfs) | 元模块 | 见上游 |
| [RikkaApps/Shizuku](https://github.com/RikkaApps/Shizuku) | App 路线拿 shell 域权限 | Apache-2.0 |
| [fynks/awesome-temporary-root](https://github.com/fynks/awesome-temporary-root) | 临时 root 方案汇总（调研来源） | 见上游 |

本项目不含上述项目的源码，只随 Release 包分发编译好的二进制（模块 `.ko` / 模块 zip / 管理器 APK），
按各自协议分发；需要源码请访问对应上游仓库。

---

## 开源协议

[GPL-3.0](LICENSE)

几点说明：

- GhostLock 打靶程序来自 MIT 协议的 `iqoo-z6-temp-root`，其版权归原作者所有；按 MIT 要求保留版权与许可声明。
- `kernelsu.ko` 是 KernelSU-Next（GPL-3.0）在内核 5.4 上的衍生构建；
  源码 = 上游对应 tag + 本仓 `ghostlock/patch_*.py` + [docs/04](docs/04-KernelSU移植.md) 的构建步骤，可完整重建。
- Zygisk Next 的许可已变更，随包分发的是二进制；如需商用或再分发，请先确认你所使用版本的许可。

*最后更新：2026-12-03*
