# iQOO Neo5S 临时 Root · KernelSU · Xposed

> 在 **BootLoader 锁定、不刷写任何分区** 的 iQOO Neo5S 上，用内核漏洞拿到临时 root，
> 以 `init_module` 加载自编译的 KernelSU-Next 模块让官方管理器接管，再注入 Vector（Xposed）框架。

![License](https://img.shields.io/badge/license-GPL--3.0-blue)
![Platform](https://img.shields.io/badge/Android-14%20%2F%20kernel%205.4.281--qgki-green)
![Status](https://img.shields.io/badge/verified-PC%20%26%20App-brightgreen)

---

## 这是什么

一台锁了 BL 的 vivo/iQOO 手机，正常情况下既不能 root、也不能刷第三方系统。本项目证明：
**在不碰任何分区的前提下**，仅靠一个内核漏洞 + 一个自编译内核模块，就能在这台机器上拿到临时 root、
让 KernelSU 管理器正常工作、并跑起 Xposed 模块。

整条链分三段：

| 段 | 做了什么 | 结果 |
|---|---|---|
| 1. 临时 root | 触发 CVE-2026-43499（GhostLock，rtmutex UAF），在内存里把当前进程改成 `init_cred` | `uid=0`、`CapEff=3fffffffff`、`Seccomp=0`、SELinux Permissive |
| 2. KernelSU | `init_module` 加载自编译的 `kernelsu.ko`（clang11 + LTO + CFI，匹配设备 GKI） | 管理器显示「工作中 / LKM (GKI1) / 越狱模式」，`su` 可用 |
| 3. Xposed | meta-overlayfs + Zygisk Next + Vector v2.1 | Vector 显示「已激活」，模块真正加载进 `system_server` |

**它不是什么**：不是永久 root，不是解锁 BL，也不能刷 ROM。重启后一切还原，属于「每次开机重来一遍」的方案。

---

## 适用范围（严格）

> ⚠️ 本项目**只**对下表这套组合做过验证。换机型、换固件、换内核都**不要**直接跑——
> 打靶用的 9 个正对照符号地址只对这一个内核成立，跑错就是瞎猜。

| 项 | 值 |
|---|---|
| 机型 | iQOO Neo5S（`V2154A` / `PD2154`） |
| 固件 | `PD2154_A_9.9.2`（OriginOS 14.1 / Android 14） |
| 内核 | `5.4.281-qgki-g00caa393cdd5`（vivo GKI，clang 11 + LTO + CFI） |
| BootLoader | locked（`ro.boot.flash.locked=1`、`securebootkeyver=4`、`rpmb_status=1`） |
| 已验证 | PC 端一条命令 11/11 次成功；App 端手机自助全流程；全新机器（清空 `/data/adb`）从零跑通 |

部署脚本里有硬闸：内核不匹配直接拒绝执行；固件不匹配需要显式 `ALLOW_OTHER_BUILD=1` 才放行。

---

## 快速开始

### 方式 A：PC 端（推荐）

下载 Release 包解压，**双击 `activate.cmd`** 即可。包里自带 Python 3.12 与 adb，
目标机器不需要 Git / Python / platform-tools。

```bat
activate.cmd                  :: 默认最多重试 3 次
activate.cmd --retry=1        :: 只试 1 次
activate.cmd --fresh          :: 先清空 /data/adb 的模块（真·全新，需当前有 root）
```

```powershell
.\activate.ps1                 # PowerShell；被策略拦住就加 -ExecutionPolicy Bypass
```

从仓库直接跑（需要 Python 3 与 adb）：

```bash
python activate.py            # 预检 → boot 闸门 → 装管理器 → 段 A → 段 B，失败自动重启重试
python activate.py probe      # 只读探测：内核 / 锁状态 / 本 boot 是否已打过靶 / 资产是否齐
python activate.py stage-a    # 只跑段 A
python activate.py recover    # Vector 失效但 KSU 还在时重新注入（不重打靶）
python activate.py reset      # 清空 /data/adb（真·全新机器）
```

### 方式 B：手机端（App + Shizuku）

`ne5s-app/` 是配套的 Android App（Neo5S Toolbox），内置全部资产。
用 Shizuku（无线调试启动）把 App 提权到 shell 域，之后点按钮即可在手机上完成同一套流程，
**不需要电脑**。详见 `docs/08-App构建与使用.md`。

---

## 成功判据（只认这三条）

| 阶段 | 判据 | 在哪看 |
|---|---|---|
| 打靶成功 | `[KID>out] uid=0(root)` | `/data/local/tmp/pr.log` |
| KSU 常驻 | `kernelsu ... Live` | `cat /proc/modules` |
| Vector 生效 | `ss_so=3 ss_libz=3` | `/data/local/tmp/inject_result.txt` |

`ss_so` = `grep -c 'zygisk_vector/zygisk' /proc/$(pidof system_server)/maps`，必须 ≥ 3。

---

## 已知限制

- **临时 root 重启即失效**：每次开机都要重新跑一遍（约 2–3 分钟）。
- **一次开机只发一枪**：同一 boot 内第二次打靶会卡死，只能长按电源重启。脚本有 boot 闸门，会先自动重启。
- **KSU 是 LKM**：模块在内存里，不是刷进 boot 的；重启后 `/data/adb` 里的模块文件还在，但需要重新 `init_module`。
- **SELinux 为 Permissive**：这是打靶的必然结果，不是本项目的选择；部分安全应用会因此报警。
- **打靶后 framework 会软重启**：`system_server` 重启、Shizuku server 被杀，属正常现象，脚本会自动等待。

---

## 仓库结构

```
IQOO-Neo5S/
├── deploy/        PC 端部署（ne5s.py + bash 脚本 + Release 打包工具）
├── skill/         DSH Agent skill：让别的 Agent 照着做就能部署
├── ne5s-app/      Android App（Toolbox）+ Shizuku 路线
├── ghostlock/     GhostLock 利用链：pr.c / perfips.c / slide 求解 / 固化脚本
├── ksu-build/     内核模块构建配置（KSU-Next 移植补丁、设备 config）
├── docs/          技术文档（原理、时序、踩坑记录）
├── research/      前期调研：降级 / 解锁方案
└── loaders/       Qualcomm firehose（备用，未使用）
```

二进制资产（`perfips` / `pr` / `absmod` / `*.ko` / 模块 zip / 管理器 APK）不进 git，
Release 包内已附带；从源码重建见 `docs/03`、`docs/04`、`docs/06`。

---

## 文档

| 文档 | 内容 |
|---|---|
| [docs/01-设备与系统](docs/01-设备与系统.md) | 设备事实、分区、ABI、锁状态 |
| [docs/02-路线演进](docs/02-路线演进.md) | 从降级到临时 root 的决策过程 |
| [docs/03-GhostLock临时root](docs/03-GhostLock临时root.md) | 漏洞原理、slide 求解、打靶参数 |
| [docs/04-KernelSU移植](docs/04-KernelSU移植.md) | struct module/task_struct 布局、CFI、direct hook |
| [docs/05-下一步](docs/05-下一步.md) | 三条通道对比与优先级 |
| [docs/06-Xposed框架](docs/06-Xposed框架.md) | Zygisk Next、Vector 版本横评、dex2oat wrapper |
| [docs/07-全链路流程](docs/07-全链路流程.md) | 端到端时序、判据纠正、每次踩坑的取证 |
| [docs/08-App构建与使用](docs/08-App构建与使用.md) | App 路线：构建、九个按钮、常见问题 |
| [deploy/README](deploy/README.md) | 部署脚本参数与失败处理表 |

给 AI Agent 用：`skill/iqoo-neo5s-temproot/SKILL.md` 是一份可执行手册（前置检查、四步部署、排障矩阵）。

---

## 已判死的路线（别再试）

| 路线 | 结论 | 依据 |
|---|---|---|
| fastboot 解锁 / `oem unlock` | ❌ | 签名校验拒绝，全部 `unknown command` |
| 改 devinfo 解锁标记 | ❌ | 写入成功但 `getvar unlocked` 仍 `no`，权威状态在 RPMB |
| 9008 短接强刷 | ❌ | 进不去 EDL；且 ARB 会拒绝低版本固件 |
| 官方降级工具降到旧版本 | ❌ | 适用列表不含 Neo5S；跨大版本 + ARB 拒绝 |
| 社区现成 5.4 KSU 模块 | ❌ | 不存在（社区只有 PD2055/4.19 的） |

唯一能真正解 BL 的路径是售后线下降级（见 `research/`），本项目是「不解 BL 的替代方案」。

---

## 第三方组件

| 组件 | 版本 | 协议 |
|---|---|---|
| [KernelSU-Next](https://github.com/rifsxd/KernelSU-Next) | v3.4.2 | GPL-3.0 |
| [Zygisk Next](https://github.com/Dr-TSNG/ZygiskNext) | 1.5.3 | GPL-3.0 |
| [Vector](https://github.com/JingMatrix/Vector)（LSPosed 分支） | v2.1 (3073) | GPL-3.0 |
| [meta-overlayfs](https://github.com/KernelSU-Next/meta-overlayfs) | v1.3.1 | GPL-3.0 |
| [Shizuku](https://github.com/RikkaApps/Shizuku) | 13.5.4 | Apache-2.0 |

本仓库不含上述项目的源码，Release 包内附带的是编译好的二进制（模块 .ko / 模块 zip / 管理器 APK），
按各自协议分发；如需源码请访问对应上游仓库。

---

## 免责声明

本项目仅用于**自有设备**的安全研究与学习。

- 只允许内存中的漏洞利用、`init_module`、`/data` 下普通文件读写；**任何刷写分区的操作都会导致不可恢复的变砖**。
- 不同固件 / 内核版本可能行为完全不同，照搬可能损坏设备；风险自负。
- 临时 root 会关闭 SELinux 强制模式，可能降低设备安全性；请勿在存有敏感数据的日常主力机上使用。
- 本项目不收集任何数据，不含遥测，不联网回传。

---

## License

[GPL-3.0](LICENSE)

*最后更新：2026-12-02*
