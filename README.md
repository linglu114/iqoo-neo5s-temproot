# iQOO Neo5S 临时 Root / KernelSU 移植

> 目标设备：**iQOO Neo5S（V2154A / PD2154）**
> 系统：`PD2154_A_9.9.2`（OriginOS 14.1 / Android 14）
> 内核：`5.4.281-qgki-g00caa393cdd5`（vivo GKI，clang 11.0.2 + LTO + CFI）
> BootLoader：**locked**（`ro.boot.flash.locked=1`、`securebootkeyver=4`、RPMB 有权威锁状态）

本项目是一个**只读攻击面**的研究项目：**不刷写任何分区、不解锁 BL、不改系统镜像**，
只利用内核漏洞（CVE-2026-43499 GhostLock）在运行时拿到临时 root，
并在内存中用 `init_module` 加载自编译的 `kernelsu.ko`，让 KernelSU 管理器可以接管。

---

## 1. 当前状态（2026-12-01）

| 里程碑 | 状态 | 证据 |
|---|---|---|
| GhostLock 临时 root（uid=0 / CapEff 3fffffffff / Seccomp 0 / SELinux Permissive） | ✅ 多次复现 | `ghostlock/pr_neo5s_success.log` |
| 内核符号表还原（179058 个符号，含结构偏移反汇编验证） | ✅ | `ghostlock/syms_all.txt`、`ghostlock/ota/neo5s.elf` |
| 设备 `struct module` 真实布局（0x3c0，非源码 0x380） | ✅ 反汇编坐实 | `docs/04` §4 |
| 设备 `struct task_struct` 布局（+0x38 thread_info / +0xc8 sched.h） | ✅ v54 内存 dump | `docs/04` §4.1 |
| clang11 + LTO + CFI 模块能被设备加载并执行 init | ✅ hello 正对照 | `ghostlock/run_v15b.log` |
| KernelSU-Next v3.4.2 移植到 5.4 并编译成功 | ✅ | `ksu-build/kernelsu_dev.ko` |
| kernelsu.ko 加载并常驻、init 走完 P30 | ✅ v55 | `ghostlock/run_v55.log` |
| direct 6 项 syscall hook（setresuid/execve/execveat/newfstatat/faccessat/reboot） | ✅ v56 | `ghostlock/run_v56.log` |
| supercall 取 fd + ioctl GET_INFO | ✅ v55（`version=33751 uapi=5`） | `ghostlock/run_v55.log` |
| `su` 可用（uid=0 / CapEff 3fffffffff） | ✅ v57 | `ghostlock/run_v57.log` |
| 管理器识别内核（工作中 · LKM · 越狱模式） | ✅ v58 | `ghostlock/run_v58.log` |
| uapi 与官方 APK 对齐（红字警告消失） | ✅ v59 | `ksu_ui_v59.png` |
| manager 调 ksud 不被 seccomp 拦 | ✅ v61 | `ghostlock/run_v61.log` |
| GhostLock 写坏的 `uts.sysname` 已修（ART 不再崩） | ✅ v62 | `ksu-build/fixuts_dev.ko` |
| **管理器超级用户列表 / 单个 App 授权** | ✅ v62 实测 | `ksu_su_t2.png`、`ksu_su_t5.png` |
| 元模块（meta-overlayfs 1.3.1）+ Zygisk Next 1.5.3 | ✅ | `docs/06` |
| Xposed 框架（Vector v2.1 / 3073）注入 system_server | ✅ | `docs/06`、`vec_status_fixed.png` |
| Xposed 模块真正加载（Fake Location 2.1.6 进 system_server） | ✅ | `docs/06` §5.1 |
| Dex 优化器包装（dex2oat wrapper）可用 | ✅ patch daemon.apk | `docs/06` §8 |
| 生产版无探针 `kernelsu_prod.ko`（409172 B） | ✅ | `ksu-build/kernelsu_prod.ko` |
| **全链路一键流程**（reboot→打靶→KSU→Zygisk→Vector→软重启→自检） | ✅ 一条命令跑通 | `docs/07`、`ghostlock/run_prod2_2216.log` |
| 免电脑（手机端自助）提权 + 管理器接管 | ⏳ 方案已定，未实施 | `docs/05` |

**一句话结论**：临时 root + 自编译 KernelSU 模块 + 官方管理器 + Xposed 框架（Vector v2.1）已经**全线打通**——
模块加载、init、6 项 syscall hook、supercall fd、`su`、管理器识别、超级用户列表与授权、
元模块 / Zygisk Next / Vector 注入 system_server / 模块实际加载 / dex2oat wrapper 全部实测通过。
只剩一个工程项：手机端免电脑流程。

---

## 2. 硬约束（不可违反）

1. **只能利用漏洞，不能刷写任何镜像**（BL 锁定，写 boot/任何分区即变砖且不可逆）。
2. 所有动作必须可回滚：临时 root = 重启即还原。
3. 不依赖电脑的最终形态：手机端自助（Termux + 无线调试 adb，见 `docs/05`）。

---

## 3. 已判死的路线（附依据，勿重复尝试）

| 路线 | 结论 | 依据 |
|---|---|---|
| fastboot 解锁（`vivo_bsp unlock_vivo` 等） | ❌ 签名校验拒绝 | 实测 `FAILED (remote: check Signature Fail)`；`fastboot flashing unlock`/`oem unlock*` 全 `unknown command` |
| 改 devinfo 0x0D/0x0E = 01 01 | ❌ BL 不读 devinfo | 写入成功但 `getvar unlocked` 仍 `no`；权威状态在 RPMB（`androidboot.rpmb_status=1`） |
| 9008 短接强刷 | ❌ 进不去 + ARB | `adb reboot edl` 无效、`fastboot oem edl` unknown command；用户实测短接后仍进不了 9008 |
| 官方降级工具降到 ≤2.10.6 | ❌ 适用场景不含 Neo5S | 官方 1.1.1 工具适用列表只有 OS4→OS5 等相邻降级；跨 Android 大版本 + ARB 拒绝 |
| 售后降级 | ⏳ 唯一现实解 BL 路径（需线下） | 酷安 46635840：售后可降到 2.10.6 之前并解锁 |
| 社区现成 5.4 KSU 模块 | ❌ 不存在 | `refs/temproot-backup` 汇总 93KB 无 Neo5S；Ghostlock APK 内嵌 ko 是 PD2055/4.19 的 |

---

## 4. 目录结构

```
IQOO-Neo5S/
├── docs/                  技术文档（本项目的核心产出）
│   ├── 01-设备与系统.md
│   ├── 02-路线演进.md
│   ├── 03-GhostLock临时root.md
│   ├── 04-KernelSU移植.md
│   ├── 05-下一步.md
│   ├── 06-Xposed框架.md
│   └── 07-全链路流程.md
├── ghostlock/             GhostLock 利用链：pr.c、perfips.c、slide 求解、打靶脚本与日志
│   ├── build/             编出的 prbin / perfips（产物，git 忽略）
│   ├── ota/               从官方 OTA 提取的 kernel.bin → neo5s.elf（git 忽略）
│   └── run_ksu_v*.sh      历次打靶脚本（每次一枪）
├── ksu-build/             内核模块构建脚本与产物（*.ko 忽略）
├── ksu-apk/               管理器 APK 与 libksud.so
├── modules/               Xposed 相关：Vector/LSPosed 各版本 zip、daemon.apk 及其 patch（git 忽略）
├── refs/                  第三方参考仓库（git 忽略，见 scripts/clone_refs.sh）
├── research/              前期调研：降级/解锁方案、抓取的网页存档
├── scripts/               抓取与截图辅助脚本
└── loaders/               Qualcomm firehose（备用）
```

---

## 5. 快速开始（复现临时 root）

前置：adb 可用、设备已连（`34493389160027Q`）、NDK clang、WSL Ubuntu-24.04 + 5.4 内核树。

```bash
# 1) 编 pr / perfips
bash ghostlock/build_all.sh        # 或见 docs/03

# 2) 首选：一条命令跑完 reboot → 打靶 → fixuts → kernelsu → Zygisk → Vector → 软重启 → 自检
#    （约 10 分钟，日志 ghostlock/run_prod2_<HHMM>.log，判据见 docs/07）
bash ghostlock/run_prod2.sh

# 备选：只做临时 root + KSU（不含 Zygisk / Xposed）
bash ghostlock/run_ksu_v62.sh

# 3) 成功判据（全部满足才算成功）
#    [KID>out] uid=0(root) ... CapEff 0000003fffffffff
#    [SEN] enforce 1→0
#    [DONE] 全流程结束(没炸)
```

**一次开机只发一枪**：同一 boot 内第二次打靶必卡死（相 0 punch 后即失效）。

### 5.1 Xposed（Vector v2.1）

```bash
bash ghostlock/build_dex2oat_patch.sh     # 从原始 daemon.apk 复现 dex2oat wrapper 修复
adb shell su -c 'sh /data/local/tmp/install_dex2oat_patch.sh'   # 部署 + 重启 daemon
adb shell su -c 'kill -9 $(pidof system_server)'                # 软重启让 zygote 加载框架
```

详见 `docs/06-Xposed框架.md`（含版本横评：v1.11.0 崩 system_server、v2.2.x 崩 linker64、v2.1 可用）。

---

## 6. 免责

仅限**自有设备**的安全研究。所有操作均在用户明确授权下进行。
临时 root 重启即失效；任何刷写分区的尝试都会导致设备不可恢复。

---

*最后更新：2026-12-01*