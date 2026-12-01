---
name: iqoo-neo5s-temproot
description: 在 iQOO Neo5S（V2154A / PD2154，Android 14，内核 5.4.281-qgki）上，不解锁 BL、不刷写任何分区，通过 GhostLock 内核漏洞拿临时 root，再用 init_module 加载自编译的 KernelSU-Next 模块让管理器接管，并注入 Vector（Xposed）框架。当用户要在 vivo/iQOO 锁 BL 机器上取临时 root、装 KernelSU、跑 Xposed，或要复现/排障这条链路时使用。Deploy temporary root + KernelSU + Vector (Xposed) on a bootloader-locked iQOO Neo5S without flashing any partition, using the GhostLock kernel exploit and an in-memory KernelSU LKM.
---

# iQOO Neo5S 临时 root / KernelSU / Vector 部署

**这是一条「只利用漏洞、不刷写任何分区」的路线**：BL 保持锁定，重启即还原。
适用于 iQOO Neo5S（V2154A / PD2154）`PD2154_A_9.9.2` / Android 14 / 内核 `5.4.281-qgki-g00caa393cdd5`。

## 何时使用

- 用户要在这类 vivo/iQOO 机器上 root，但 BL 锁着、不想/不能解锁
- 要装 KernelSU（管理器显示「工作中 · LKM (GKI1)」）或跑 Xposed（Vector）
- 要排查这条链路为什么卡住（打靶失败 / 模块加载失败 / Vector 未注入）

**不适用**：内核不是 `5.4.281-qgki-g00caa393cdd5` 的机器——`ctrl.txt` 的符号地址只对这一个内核成立，
换内核必须重新做符号表（`docs/04`），不要试。

## 三条硬约束（违反即事故）

1. **不刷写任何分区**。BL 锁定 + `securebootkeyver=4` + RPMB 权威锁状态，写错即不可逆变砖。
   允许的只有：内存里的漏洞利用、`init_module` 加载、`/data` 下普通文件读写。
2. **一次开机只发一枪**。同一 boot 内第二次打靶必卡死。失败就 `adb reboot` 重来。
3. **临时 root 重启即失效**。每次开机都要重跑；这不是「装完就永久」。

## 前置检查（先做，别跳）

```bash
bash deploy/00-probe.sh
```

必须满足：

| 键 | 期望 | 说明 |
|---|---|---|
| `kernel` | `5.4.281-qgki-g00caa393cdd5` | 不匹配直接停手 |
| `flash_locked` | `1` | 本项目的前提就是 BL 锁着 |
| `boot_shot` | `no` | `yes` ⇒ 本 boot 已打过靶，先重启 |
| `perf_event_paranoid` | `-1` | 不是则 `perf_event_open` 会被拦，采样失败 |
| `dev_perfips` 等 9 项 | 数字（非 `MISSING`） | 缺则先跑 `deploy/01-setup.sh` |

资产（`ne5s-app/assets/`，不进 git）从 Release 下载或自行编译，缺失时 `01-setup.sh` 会列出清单。

## 部署

```bash
bash deploy/01-setup.sh     # 投放 9 个文件到 /data/local/tmp，校验大小
bash deploy/02-stage-a.sh   # 采样 → 求 slide → 打靶 → KSU → zygiskd → injector → kill zygote
bash deploy/04-recover.sh   # 仅当 Vector 失效但 KSU 还在：不重打靶，重新注入
bash deploy/03-stage-b.sh   # 等 injector 落盘 → 只读判定（自己会等 4 分钟）
```

或一键 `bash deploy/run-all.sh`。

**段 A 之后手机会软重启几次、adb 掉线 30–60 秒、App 退出——都是设计行为，不要惊慌也不要重试。**

## 成功判据（缺一不可）

段 A 的 `/data/local/tmp/post_prod2.out`：

```
init_module OK
kernelsu 438272 0 - Live 0x... (O)
zygiskd ready after 2s
nsdaemon_n=1
killing zygote64=[...]
READY_FOR_B=1
=== POST-A DONE ... ===
```

段 B 的 `/data/local/tmp/inject_result.txt`：`ss_so=3 ss_libz=3 zy_so=3 zy_libz=3`
（判据是 `grep -c 'zygisk_vector/zygisk' /proc/<system_server>/maps`，**不是** `znctl status` 的 `zygote_states`，
那个字段与注入成败无关；`znctl dump-zn` 在手工注入路径下也恒为 0，不可信。）

界面：KernelSU-Next「工作中 · LKM (GKI1) · v3.4.2」；Vector「已激活 2.1 (3073) · API 101」。

## 卡住了怎么查（按出现频率排序）

| 现象 | 根因 | 处理 |
|---|---|---|
| `NOSLIDE` | 样本不足或两候选打平 | 不猜，重启重来 |
| `init_module FAILED (errno=22)` | 符号没解析全，`kptr_restrict` 不是 0 | 看 post 日志里 `kptr_restrict=` 那行 |
| `nsdaemon_n=0` | zygiskd 落在 `u:r:shell:s0`，无权限 accept zygote | daemon 必须 `runcon u:r:system_server:s0` 起 |
| `zn_procs=0` + `.abort_msg` 显示 `Module files corrupted` | 模块目录有 KernelSU 的 `update` 待生效标记，zygiskd 视为 pending 直接 abort | `rm -f /data/adb/modules/*/update` 后重启 zygiskd（post.sh 已自动清） |
| `zy_so=3` 但 `ss_so=0` | lspd 没抢到 `serial`，system_server 二次重启没发生 | 先跑 `deploy/04-recover.sh`，仍失败再整机重启重跑段 A |
| 用了一阵后 Vector 突然失效（`ss_so=0 zy_so=0`，daemon/lspd 都没了，但 `kernelsu=1`） | system_server 崩溃 → zygote 重启 → processgroup 清理连带杀掉 daemon | **不用重新打靶**，跑 `bash deploy/04-recover.sh`，30–90 秒恢复 |
| adb 一直不回来 | system_server 崩溃循环 | `adb reboot` 后从 01 重来 |

已排除、不要再试的方向：`hook_mode`（0 与 255 都失败）、`linker`（builtin 与 default 都失败）、
`memory_type`、KernelSU 内核侧 zygisk（ksunext 内核里没有 zygisk 注入代码）、Shizuku UserService（13.6 有 regression）。

## 更深的文档

- `docs/03-GhostLock临时root.md` —— 漏洞原理、三个相、slide 求解
- `docs/04-KernelSU移植.md` —— struct module/task_struct 布局、CFI、direct hook、6 项 syscall hook
- `docs/07-全链路流程.md` —— 段 A/段 B 时序、zygiskd 的域、判据纠正（**排障先看这篇**）
- `deploy/README.md` —— 部署脚本的参数与失败处理

## 不要做的事

- 不要 `fastboot flash` / `fastboot oem unlock`（签名校验拒绝，且可能变砖）
- 不要试 9008 短接强刷（进不去 + ARB 拒绝）
- 不要在同一次开机里重复打靶
- 不要在 app 里跑这套脚本（App 域看不到 `/system/bin/su`，mount namespace 不同）
