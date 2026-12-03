# AGENTS.md — 项目规范

项目：**iQOO Neo5S（V2154A / PD2154）** 临时 root + KernelSU 移植
设备：`PD2154_A_9.9.2` / Android 14 / 内核 `5.4.281-qgki-g00caa393cdd5` / **BL locked**

本文件是给人和 AI 的行为约定。动手前先读完第 1、2、4 节。

---

## 1. 硬约束（违反即事故）

1. **不得刷写任何分区**。BL 锁定 + secureboot keyver 4 + RPMB 锁，写错即不可逆变砖。
   允许的只有：内存中的漏洞利用、`init_module` 加载、`/data` 下的普通文件读写。
2. **不做不可逆操作**：不格式化、不 wipe、不改 BL/ARB 相关分区。
3. **不擅自重启到 bootloader**；任何需要断连/重启的动作先说明后果。
4. 授权是**按次**的：上一轮的「可以随意操作」不能当作这一轮的授权。

---

## 2. 打靶纪律（血泪总结）

- **一次开机只发一枪**：同一 boot 内第二次打靶必卡死（相 0 punch 只对首次有效）。
  失败就 `adb reboot` 重来，不要在同 boot 内重试。
- **打靶前显式确认**：设备在线、`boot_completed=1`、load 低于阈值。
- **关窗铁律**：恢复 SELinux 执法态（`setenforce 1`）必须排在所有 root 动作之后；
  先翻回 enforcing 就再没有窗口了。
- **活窗口里绝不**：`rmmod` 出货模块、跑 `ksud post-fs-data`/`late-load`/`bootstrap`。
- **判据纪律**：多判据 + 正对照；「没有那一行」≠「失败了」，失败路径必须自己把回执打出来。
- 内核 panic 前日志进不了任何设备（`console=null`），要用**落盘探针**（`/data/local/ksu_probe.txt`）取证。
  （注：实测 `/data/local/tmp` 在本机**重启不清空**；仍建议探针写 `/data/local/`。）
- **改 smali 必须 grep 验证替换生效**；apktool 重打包产物**必须 `zipalign -p 4`**，否则 so 从 apk 加载会 `dlopen failed`。
- 模块目录（`/data/adb/modules/...`、`/data/adb/lspd`）权限 0700 root，读写一律走 `su -c 'sh /data/local/tmp/x.sh'`；
  **复杂命令不要塞进 `adb shell su -c '...'`**（adb 会二次解析引号），先写 .sh push 再执行。
- **zygiskd 换模块 / 重启后必须重扫**：`zygiskd stop` + `kill -9 $(pidof zygiskd64)` + 删 `/data/adb/zygisksu/modules_info` + `nohup sh /data/adb/modules/zygisksu/post-fs-data.sh &`，
  否则 status 里没有 `modules64` 行、Xposed 模块不会加载（详见 `docs/07` §4.2）。
- **每一枪打靶之后必须加载一次 `fixuts_dev.ko`**（`absmod /data/local/tmp/fixuts_dev.ko`）：
  GhostLock 会把 `init_uts_ns.name.sysname` 写成 `"Linu"+0x01`，导致 ART 的
  `CHECK(strcmp(uts.sysname,"Linux")==0)` abort —— 管理器 libsu root shell（`:root:0`）、`artd` 全崩，
  超级用户页永远转圈。v62 的 `post_ksu_check10.sh` 已内置这一步。

---

## 3. 环境事实（不要重复勘查）

| 项 | 值 |
|---|---|
| adb | `${ANDROID_HOME}/platform-tools/adb.exe`（或 PATH 里的 adb），设备序列号用 `adb devices` 自查 |
| NDK clang | `${ANDROID_HOME}/ndk/<版本>/toolchains/llvm/prebuilt/windows-x86_64/bin/clang.exe` |
| WSL | Ubuntu-24.04，用户 `builder`（sudo 免密） |
| 设备内核树 | WSL `/home/builder/kernel-54`（android11-5.4-lts，5.4.302）+ `out-dev`（clang11/LTO/CFI） |
| clang11 | WSL `/home/builder/clang11/bin`（Android clang 11.0.1 = r383902） |
| KSU 源码 | WSL `/home/builder/ksunext`（KernelSU-Next v3.4.2） |
| 符号表 | `ghostlock/syms_all.txt`（179058 行，格式 `addr type name`） |
| 设备 config | `ksu-build/device_config`（5651 项，来自 `/proc/config.gz`） |
| apktool | `modules/apktool.jar`（2.11.1）+ `<JDK17+>/bin/java.exe` |
| zipalign | `${ANDROID_HOME}/build-tools/<版本>/zipalign.exe`（apk 重打包后必须 `-f -p 4`） |
| dex 反汇编 | `${ANDROID_HOME}/build-tools/<版本>/dexdump.exe` |
| Xposed 模块 | `/data/adb/modules/zygisk_vector`（Vector v2.1）、`/data/adb/modules/zygisksu`（Zygisk Next 1.5.3）、`/data/adb/modules/meta-overlayfs` |

**Windows 侧 shell 注意事项**
- 用 `win_bash`（真 MSYS bash），不要用走 PowerShell 的 `bash` 工具（`ls -la` 会报错）。
- 该环境**缺 `chmod`、`tee`、`strings`、`nohup`**：脚本一律 `bash x.sh` 调用，不要 `chmod +x`；重定向用 `> log 2>&1`。
- 路径含中文/空格时，命令里 `MSYS_NO_PATHCONV=1`（尤其 `llvm-nm`/`adb push`）。
- `win_bash` 是持久 shell：cwd 与 `export` 会残留，切目录用 `workdir` 参数。

---

## 4. 代码与路径规范

- 项目内脚本**不得出现旧工作区路径**（`.../deepseek-harness/默认工作区`），统一用仓库根（`ROOT=$(git rev-parse --show-toplevel)`）。
- 新增脚本放 `ghostlock/`（利用链）或 `scripts/`（辅助），必须可重复执行。
- 每次打靶的日志保留在 `ghostlock/_archive/run_*.log`（本机存档，不入库），**日志是本项目最重要的证据**，不要删、不要覆盖。
- 二进制产物（`*.ko`、`build/*`、`ota/*`、`*.apk`、`refs/`）进 `.gitignore`，**构建方法必须写进 docs**，保证可重建。
- 文档与代码同步：改了核心机制就更新 `docs/` 对应章节，并在 README 的状态表里改状态。
- skill 手册同步：改了 `skill/iqoo-neo5s-temproot/SKILL.md` 后跑 `bash deploy/dev/sync-skill.sh`（DSH 的 `skill` 工具读 `~/.dsh/skills/` 副本，不同步 Agent 拿到的就是旧手册）。

---

## 5. Git 规范

- **仓库已开源**（2026-12-03 用户授权）：<https://github.com/linglu114/iqoo-neo5s-temproot>，主分支 `master`，首个发布 `v1.0.0`。日常提交可正常 push；**新建仓库或换平台仍要用户明确授权**。
- **Release 只挂两个资产**：`neo5s-temproot-<ver>.zip` 与 `neo5s-toolbox-<ver>.apk`；tar.gz、`SHA256SUMS` 文件、日志都不上传，校验值写进 release notes。
- 发布前跑 `bash deploy/dev/check-skill.sh`（必须 `SKILL_CHECK_OK`）与 `NEO5S_VER=vX.Y.Z bash deploy/dev/make-release.sh`。
- 提交信息格式：`<区域>: <做了什么>`，例如
  - `ghostlock: 修复 find_self_task 假阳性，加几何闸门`
  - `ksu: 定位 5.4 崩溃点 ksu_syscall_hook_init`
  - `docs: 补充 struct module 布局推导`
- 一次提交只做一件事；先 `git status` 确认没有把大文件带进去。
- 大文件（>5MB 文本、任何二进制）先问自己「能不能重建」，能就 ignore。

---

## 6. 检索优先于试错

遇到卡点先搜（酷安 `~/.dsh/skills/coolapk-search/coolapk.mjs`、GitHub、XDA），
确认没有现成方案再自研。本项目的两个客观事实：
- **社区没有 Neo5S / 5.4.281-qgki 的 KSU 模块**（`refs/temproot-backup` 全量汇总已确认）。
- 官方与售后是唯一能解 BL 的通道，本项目的临时 root 路线是「不解 BL 的替代方案」。

---

*本文件随项目演进更新。*