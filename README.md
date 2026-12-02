# iQOO Neo5S 临时 Root / KernelSU 移植

> 目标设备：**iQOO Neo5S（V2154A / PD2154）**
> 系统：`PD2154_A_9.9.2`（OriginOS 14.1 / Android 14）
> 内核：`5.4.281-qgki-g00caa393cdd5`（vivo GKI，clang 11.0.2 + LTO + CFI）
> BootLoader：**locked**（`ro.boot.flash.locked=1`、`securebootkeyver=4`、RPMB 有权威锁状态）

本项目是一个**只读攻击面**的研究项目：**不刷写任何分区、不解锁 BL、不改系统镜像**，
只利用内核漏洞（CVE-2026-43499 GhostLock）在运行时拿到临时 root，
并在内存中用 `init_module` 加载自编译的 `kernelsu.ko`，让 KernelSU 管理器可以接管。

---

## 0. 给 AI Agent 的提示词

> 如果你是接手这个仓库的 AI Agent，先读这一节，再决定要不要往下读。

**你要做的事**：把「iQOO Neo5S 上不解 BL、不刷写分区、用内核漏洞取临时 root，再加载自编译 KernelSU 模块让管理器接管，
最后注入 Vector（Xposed）」这条链跑通，或回答它为什么跑不通。

**四条铁律**：

1. **绝不刷写任何分区**。`fastboot flash` / `fastboot oem unlock` / 9008 短接 全部判死（签名校验 + RPMB + ARB），
   试一次就可能把机器变砖。本项目只允许：内存漏洞利用、`init_module`、`/data` 下普通文件。
2. **内核必须是 `5.4.281-qgki-g00caa393cdd5`**。`ctrl.txt` 里 9 个正对照符号的地址只对这个内核成立；
   换内核等于瞎猜，会被 `deploy/02-stage-a.sh` 直接拒绝。
3. **一次开机只发一枪**。同 boot 内第二次打靶必卡死，失败就是 `adb reboot` 重来。
4. **临时 root 重启即失效**。不是「装完就永久」，每次开机都要重跑。

**你的入口**：首选一条命令，已经固化（预检 + boot 闸门 + 自动重试 + 日志归档）。
PC 侧已 **Python 化**，Release 包内自带 `runtime/python`（3.12 embeddable）与 `runtime/platform-tools/adb.exe`，
所以**目标机器不需要 Git / Python / platform-tools**。

**Windows**（不需要 Git Bash）：

```bat
activate.cmd                     :: 包根下双击也行，或在 cmd 里运行
activate.cmd --retry=1            :: 只试 1 次
activate.cmd --fresh              :: 先清 /data/adb 的模块（真·全新，需当前有 root）
```

```powershell
.\activate.ps1                   # PowerShell；被策略拦住就加 -ExecutionPolicy Bypass
```

**任意有 Python 的环境**（仓库里就是这么跑）：

```bash
python activate.py                     # 默认最多重试 3 次（= all）
python activate.py all --retry=1        # 只试 1 次
python activate.py all --reboot         # 强制先重启
python activate.py all --fresh          # 先清 /data/adb 的模块（真·全新，需当前有 root）
bash deploy/run-all.sh                  # bash 兼容入口，参数相同
```

> `activate.cmd` / `activate.ps1` 只做两件事：先找**包内** `runtime\python\python.exe`（再退系统 `py`/`python`）、
> 把参数原样交给 `activate.py`。所以目标机上什么都不用装；只有 runtime 被删掉时才需要系统 Python。

它会：探测 → **预检**（内核 / `perf_event_paranoid=-1` / 15 个资产）→ **boot 闸门**（本 boot 已打靶则自动重启，绝不硬打）→ **装两个管理器 APK**
→ 投放资产 → 段 A → 等 adb 恢复 → 段 B。失败自动 `reboot` 重试，每轮日志落在 `deploy/.work/run_<时间戳>/`。

需要分步定位时（每个都能单独跑）：

```bash
python activate.py probe       # 只读探测：内核/锁状态/是否已打过靶/资产是否齐
python activate.py managers    # 安装 KernelSU-Next / Vector 管理器（幂等）
python activate.py setup       # 投放 13 个打靶资产到 /data/local/tmp（幂等）
python activate.py stage-a     # 采样 → 求 KASLR slide → 打靶 → KSU → 模块 → zygiskd → injector → kill zygote
python activate.py stage-b     # 等 injector 落盘 → 只读判定
python activate.py recover     # 独立用途：Vector 失效但 KSU 还在时重新注入，不重打靶
python activate.py reset       # 清空 /data/adb 的模块与 ksud（真·全新机器；需当前有 root）
```

bash 等价物：`deploy/00-probe.sh` … `deploy/04-recover.sh`（行为一致）。

**不要自己写新脚本**——这套已经跑通并固化（累计 11 次全流程 11 次成功），改成别的顺序大概率失败
（段 A 里 zygiskd 必须以 `u:r:system_server:s0` 起、lspd 必须在 kill zygote **之后**起，顺序错了静默失败）。

**真卡死就停手**：`pr.log` 停在「即将 punch」、`adb devices` 空且 90 秒不回来 ⇒ 让用户长按电源 10 秒，
不要继续发 adb 命令（脚本等 180s 会自己停下并提示）。

**唯一可信的判据**（不要用别的）：

| 阶段 | 判据 | 文件 |
|---|---|---|
| 打靶成功 | `[KID>out] uid=0(root)` / `init_module OK` | `/data/local/tmp/post_prod2.out` |
| KSU 常驻 | `/proc/modules` 里有 `kernelsu ... Live` | 同上 |
| Vector 注入 | `ss_so=3 ss_libz=3`（= `grep -c 'zygisk_vector/zygisk' /proc/<ss>/maps` ≥ 3） | `/data/local/tmp/inject_result.txt` |

**已被证伪、不要再试**：`znctl` 的 `zygote_states` / `dump-zn` 的 `Injected Processes`（恒为 0，与真实注入无关）、
`hook_mode`（0/255 都失败）、`linker`（builtin/default 都失败）、`memory_type`、
KernelSU 内核侧 zygisk（ksunext 内核里没有这段代码）、Shizuku **UserService**（13.6.0 有 regression，13.5.4 也会
`provider is null`）、在 App 域 exec `su`（`/system/bin/su` 只在 shell 域的 mount namespace 里存在）。

**排障顺序**：先看 `docs/07-全链路流程.md`（时序与判据纠正都在里面），再看 `deploy/README.md` 的失败处理表，
最后才动代码。`ghostlock/` 下 300+ 个脚本是探索期留存，**不要照着它们改**——里面很多是被证伪的路径。

**两条部署路线共存**：`deploy/`（PC 端 adb，推荐给 agent）与 `ne5s-app/`（Android App + Shizuku，人工点按钮）。
两者共用同一套设备端脚本（`post.sh` / `injector.sh` / `chk3.sh`），行为与判据一致。

**给 Agent 安装本仓库 skill**：把 `skill/iqoo-neo5s-temproot/` 复制到 `~/.dsh/skills/` 即可自动加载；
**但 Release 包不需要安装**——包里 `SKILL.md` 就在包根第一层，让用户右键复制它的路径贴给 Agent 就行。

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
├── deploy/                ★ PC 端部署脚本（不依赖 App）：00-probe / 01-setup / 02-stage-a / 03-stage-b / run-all
├── skill/                 DSH skill，复制到 ~/.dsh/skills/ 让其他 Agent 自动学会部署
├── ghostlock/             GhostLock 利用链：pr.c、perfips.c、slide 求解、打靶脚本与日志
│   ├── build/             编出的 prbin / perfips（产物，git 忽略）
│   ├── ota/               从官方 OTA 提取的 kernel.bin → neo5s.elf（git 忽略）
│   └── run_ksu_v*.sh      历次打靶脚本（每次一枪；300+ 个是探索期留存，含已证伪路径，别照抄）
├── ne5s-app/              Android App（Toolbox）+ Shizuku：手机端点按钮跑同一套流程
│   └── assets/            设备端脚本与二进制（二进制 git 忽略）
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

前置：adb 可用、设备已连、NDK clang、WSL Ubuntu-24.04 + 5.4 内核树，以及 `ne5s-app/assets/` 里的 9 个资产。

### 5.0 推荐入口：`deploy/`（PC 端，不依赖 App）

```bash
bash deploy/00-probe.sh     # 只读探测：内核 / BL 锁 / 是否已打过靶 / 资产是否齐
bash deploy/01-setup.sh     # 投放 9 个资产到 /data/local/tmp
bash deploy/02-stage-a.sh   # 采样 → 求 slide → 打靶 → KSU → zygiskd → injector → kill zygote
bash deploy/03-stage-b.sh   # 等 injector 落盘 → 只读判定
# 或一键：bash deploy/run-all.sh
```

详细参数与失败处理见 `deploy/README.md`；机制与时序见 `docs/07-全链路流程.md`。

### 5.1 历史脚本（探索期，保留作证据）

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

### 5.2 Xposed（Vector v2.1）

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