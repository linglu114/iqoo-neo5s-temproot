---
name: neo5s-project-map
description: iQOO Neo5S 临时 root 仓库的项目地图——接手这个仓库时先读，用来定位「某个东西在哪、改哪里、从哪条入口跑」，不必通读全部文件。列出 deploy/ne5s.py 的各子命令、设备端五个脚本的职责、ghostlock/ 的 C 源码与构建脚本、ne5s-app 的四个 Java 类、docs 索引，以及三条执行链（PC / App / Release 包）的调用关系与改动硬约束。Use when you need to navigate this repository: find which file implements a step, decide where to patch, understand how the deploy/app/release paths relate, or onboard to the project. Trigger phrases: 项目地图、目录结构、这个仓库怎么组织、改哪里、从哪看起。
---

# iQOO Neo5S 项目地图

这个仓库只有一件事：在**不刷写任何分区**的 iQOO Neo5S 上，用 GhostLock 拿临时 root，
再以 `init_module` 加载自编译的 KernelSU-Next 模块，最后注入 Vector（Xposed）。

本文件是**地图**，不是教程。要照着做，读 [`skill/iqoo-neo5s-temproot/SKILL.md`](../iqoo-neo5s-temproot/SKILL.md)；
要理解原理，读 `docs/`。这里只回答「东西在哪、按什么顺序被调用、改的时候会连累谁」。

> 三条铁律（任何改动之前先记住）：**不刷写任何分区** · **同一 boot 只打一枪** · **内核必须正好是 `5.4.281-qgki-g00caa393cdd5`**。

## 1. 三条执行链

同一套设备端脚本，有三个入口。先认清你站在哪条链上，再决定读哪个文件。

| 链 | 入口 | 谁在用 | 编排逻辑在哪 |
|---|---|---|---|
| **PC（权威）** | `python deploy/ne5s.py all` | 命令行用户、CI、人手 | `deploy/ne5s.py` 的 `cmd_all` |
| **PC（包）** | `activate.cmd` / `activate.ps1` / `python activate.py` | 下载 Release 包的人 | `activate.py` → `deploy/ne5s.py all` |
| **App** | Toolbox 九个按钮 | 只有手机、没电脑 | `ne5s-app/src/com/ne5s/toolbox/Pipeline.java` |

`deploy/run-all.sh` 是 `ne5s.py` 之前的 bash 版编排，仍可用但功能少（无 boot 闸门、无自动重试），
新改动一律落在 `ne5s.py`。

调用关系（PC 链）：

```text
deploy/ne5s.py all
  ├─ probe        只读预检（内核/锁状态/boot_id/资产/本 boot 是否已打靶）
  ├─ setup        推送 assets 到 /data/local/tmp（按 sha 跳过已存在）
  ├─ managers     安装 KSU-Next 与 Vector 管理器 APK（失败不阻塞）
  ├─ stage_a      perfips 采样 → slide.py 解 KASLR → pr 打靶 → 设备端 post_prod2.sh
  ├─ stage_b      轮询 inject_result.txt，读 ss_so / ss_libz
  └─ recover      （单独入口）KSU 还在、Vector 掉了时重建注入，不重打靶
```

设备端的分工：`post_prod2.sh` 负责段 A（KSU + zygiskd + 模块安装 + 等 daemon detach），
`injector.sh` 负责段 B（kill zygote → 等 nsdaemon → 起 lspd → 轮询 maps），两者都由 PC/App 侧
**以 shell 域启动**，内部再用 `su -c` 做 root 操作。

## 2. 目录地图

| 目录 | 是什么 | 什么时候进去 | 别动什么 |
|---|---|---|---|
| `deploy/` | PC 部署：`ne5s.py`（唯一编排）、bash 分步脚本、Release 打包、runtime（内置 Python + adb + 驱动） | 改部署流程、加参数、改失败处理 | `runtime/` 是二进制，不进 git |
| `ghostlock/` | 利用链：C 源码（pr/perfips/absmod/fixuts）、slide 求解、设备端五个脚本、KSU 构建与补丁、历史日志 | 改打靶/注入细节、重编内核模块 | `_archive/` 是本机存档，不发布 |
| `ne5s-app/` | Android Toolbox：4 个 Java 类 + `assets/`（全部二进制资产）+ 构建产物 | 改 App、重建 APK | `build/` 不进 git；`assets/*.zip/*.apk/*.ko` 也不进 git |
| `ksu-build/` | 内核模块构建现场：`device_config`、试编译的 `*.ko`、`hello54*` 正对照 | 重编 `kernelsu_prod.ko` | 只有 `device_config` 与 `.gz` 进 git |
| `docs/` | 技术文档 01–08 | 查原理、查某次踩坑的取证 | `_local/` 是过程存档，不发布 |
| `research/` | 前期调研（设备资料、方案评估） | 查历史判断依据 | 只有 `dev.md` / `sup.md` / `vivo.md` 进 git |
| `shizuku/` | Shizuku 依赖的 aar/jar（构建 App 用） | 重建 APK 缺类时 | 只有解包脚本进 git |
| `loaders/` | Qualcomm firehose（备用，未使用） | 一般不用 | — |
| `skill/` | 给 Agent 的两份手册：`iqoo-neo5s-temproot`（怎么部署）、`neo5s-project-map`（本文件） | 接手项目第一站 | 改目录结构后要同步更新 |

## 3. 按任务找文件

| 我想… | 改这里 | 连带要做的 |
|---|---|---|
| 改部署流程 / 加参数 / 改失败处理 | `deploy/ne5s.py`（`cmd_*` 函数） | 跑 `python deploy/ne5s.py probe` 自测 |
| 改段 A（打靶后的 KSU/模块/daemon） | `ghostlock/post_prod2.sh` | 同步 `ne5s-app/assets/post.sh` + 重建 APK + 重打 Release |
| 改段 B（注入时序） | `ghostlock/injector.sh` | 同上，另加 `ne5s-app/assets/injector.sh` |
| 改成功判据 / 自检输出 | `ghostlock/chk3.sh`、`ghostlock/probe.sh` | 同步 assets；`deploy/ne5s.py` 的解析正则跟着改 |
| 改崩溃后恢复 | `ghostlock/recover.sh` | 同步 assets + 重建 APK |
| 改打靶参数 | **别改** | `pr` 的参数按本机内核校准，写在 `ne5s.py` 的 `cmd_stage_a`；换参数等于换一套符号假设 |
| 重编 KernelSU 模块 | `ghostlock/build_prod*.sh` + `ghostlock/patch_*.py` | 按 `docs/04` 的 clang11 + LTO + CFI 步骤 |
| 改 App 界面/流程 | `ne5s-app/src/com/ne5s/toolbox/{MainActivity,Pipeline,ShizukuExec,ApkProvider}.java` | 改完 `bash ghostlock/build_toolbox_apk.sh` 重建 APK |
| 打 Release 包 | `deploy/dev/make-release.sh` | 改完跑 `bash deploy/dev/check-skill.sh` |
| 校验文档与脚本没脱节 | `deploy/dev/check-skill.sh` | 输出必须是 `SKILL_CHECK_OK` |

## 4. 设备端五个脚本（都在 `ghostlock/`，运行时推到 `/data/local/tmp`）

| 脚本 | 职责 | 日志 |
|---|---|---|
| `post_prod2.sh` | 段 A：`kptr_restrict=0` → fixuts → `init_module kernelsu` → 装三个模块（zygisksu → vector → meta）→ 起 zygiskd → 等 daemon detach | `/data/local/tmp/post_prod2.out` |
| `injector.sh` | 段 B：kill zygote64 → 等 `zn-nsdaemon` → 起 lspd（顶替 serial）→ 轮询 system_server maps → 写结果 | `/data/local/tmp/injector.out`、`inject_result.txt` |
| `chk3.sh` | 只读自检：KSU、进程、`ss_so/ss_libz/zy_so/zy_libz`、lspd cli status | 输出即结果（由 injector 落盘） |
| `probe.sh` | 轻量探测，给 App 状态栏用（不写文件） | stdout |
| `recover.sh` | KSU 还在但 Vector 掉了：起 daemon → 放 injector → kill zygote | `/data/local/tmp/recover.out` |

## 5. 判据：只信这四个

| 要证明 | 看什么 |
|---|---|
| 拿到 root | `/data/local/tmp/pr.log` 里的 `[KID>out] uid=0(root)` |
| KSU 常驻 | `cat /proc/modules` 有 `kernelsu ... Live` |
| zygote 已注入 | `/proc/$(pidof zygote64)/maps` 里 `zygisk_vector/zygisk` ≥ 3 段 |
| Vector 已进 system_server | `/proc/$(pidof system_server)/maps` 里 `zygisk_vector/zygisk` ≥ 3 段与 `libzygisk` ≥ 3 段 |

**不可信、不要拿来下结论**：`zygote_states` / `zygote_state_N`、`znctl dump-zn` 的 `Modules`/`Injected Processes`、
`hook_mode`、`linker`、`memory_type`、`system_server` 的重启次数。这些读的是静态文件或内部状态，
手工注入路径下与实际注入结果不一致。

## 6. 改动的硬约束

1. **不刷写任何分区**，只做内存利用、`init_module`、`/data` 下文件读写。
2. **一次开机只打一枪**：`cmd_stage_a` 会读 `boot_id` 与 `last_boot_id` 比对；不要绕过这个闸门。
3. **改设备端脚本必须三处同步**：`ghostlock/` → `ne5s-app/assets/` → 重建 APK；
   并且 `deploy/assets.manifest` 的 sha256 会失配，要跑 `deploy/dev/pack-assets.sh` 重生成。
4. **不要放宽内核/固件闸门**：`EXPECT_KERNEL` 与 `ALLOW_OTHER_BUILD` 是防止别人在错的内核上瞎打靶。
5. **Release 包只装运行所需**：`deploy/` + `assets/` + `SKILL.md` + 入口脚本；`docs/`、`ghostlock/`、本文件都不进包。
6. 改完接口（子命令、参数、脚本名）要同步 `skill/iqoo-neo5s-temproot/SKILL.md` 与 `deploy/README.md`，
   `check-skill.sh` 会检查其中一部分引用。

## 7. 文档索引（需要深挖时）

| 文档 | 内容 |
|---|---|
| `docs/01-设备与系统.md` | 设备事实、分区、ABI、写保护状态 |
| `docs/02-路线演进.md` | 为什么最终是临时 root（结论版） |
| `docs/03-GhostLock临时root.md` | 漏洞原理、slide 求解、三道相 |
| `docs/04-KernelSU移植.md` | 设备布局、CFI、direct hook、构建步骤 |
| `docs/05-下一步.md` | 未完成方向 |
| `docs/06-Xposed框架.md` | Zygisk Next / Vector 版本横评、dex2oat 修复 |
| `docs/07-全链路流程.md` | 端到端时序、判据纠正、每次踩坑的取证（排障首选） |
| `docs/08-App构建与使用.md` | App 路线：构建、九个按钮、常见问题 |
| `deploy/README.md` | 部署参数、失败处理表、实测记录 |

## 8. 不要做的事

- 不要通读 `ghostlock/_archive/`：那是本机存档的几百个一次性实验脚本，已 gitignore，不在发布范围。
- 不要在 Release 包里找 `docs/` 或本文件：包里没有。
- 不要依赖 `.gitignore` 移除已追踪文件：必须 `git rm --cached`（历史上踩过两次）。
- 不要把脚本里的路径写死成本机绝对路径：一律 `$(dirname "$0")` 或环境变量（`ADB`/`ANDROID_HOME`/`JAVA_HOME`）。

---

*本文件随仓库结构演进更新。目录或入口变了，先改这里，再改代码。*