# 04 · KernelSU 移植到 5.4.281-qgki（核心）

目标：在 **不刷写 boot.img** 的前提下，用 GhostLock 的临时 root 把自编译的
`kernelsu.ko` 用 `init_module` 加载进内核，让 KernelSU 管理器接管。

---

## 1. 选哪个分支

| 分支 | 对 5.4 的支持 | 能否用于本项目 |
|---|---|---|
| 原版 KernelSU（tiann） | v1.0 起**放弃非 GKI**；最后支持版 `v0.9.5` | ❌ v0.9.5 的 `ksud` **没有 `late-load` 子命令**（grep `userspace/ksud/src/cli.rs` 确认），无法在临时 root 下动态 insmod |
| KernelSU-Next v3.4.2 | `libksud.so` 的 KMI 只有 android12-5.10 … android17-6.18，**无 5.4** | ✅ **选它**：源码有 `symbol_resolver` 运行时解析 + 可自行编译 |
| SukiSU Nova | 「旧内核最低 4.14+，但需要自行编译内核」 | ❌ 要求刷内核，违反硬约束 |
| TomiSU / NyxSU | 内置 GhostLock 档案覆盖 5.10 → 6.18 | ❌ 无 5.4 |
| KernelPatch lkm | 支持 Linux 3.18–6.6 | ⏳ 备选：官方 DDK 的 mapping.json 无 `android11-5.4`，需自己造 DDK |

**「越狱模式」的真相**：它 = `ksud late-load`，即先在临时 root 下 `insmod kernelsu.ko`，
再让管理器加载。**不是**不依赖内核态。管理器显示「工作中 [越狱模式]」的判据是
`userspace/ksud/src/ksucalls.rs` 的 `is_late_load()` 读 `KSU_GET_INFO_FLAG_LATE_LOAD`。
我们直接 insmod 自编 ko，管理器会显示 **`lkm`** 模式——功能等价，只是标签不同。

---

## 2. 构建 5.4 内核树（基础设施）

### 2.1 源码与工具链

```
源码: git clone --depth 1 -b android11-5.4-lts https://android.googlesource.com/kernel/common
      → /home/builder/kernel-54 (WSL)，HEAD 73e89fa56，5.4.302
工具: AOSP prebuilt clang r383902 (clang 11.0.1, Android 6443078)
      https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/refs/heads/android11-release/clang-r383902.tar.gz
      (只有 android11-release 分支可用，master 返回 400)
      解压到 /home/builder/clang11
交叉: gcc-aarch64-linux-gnu 13.3.0（只用于 prepare 阶段）
```

### 2.2 三个必坑

1. **不要用 clang-14 编 5.4**：`arch/arm64/include/asm/kgdb.h:21` 的
   `asm("brk %0"::"I"(1025))` 会报 `value '1025' out of range for constraint 'I'`。
2. **必须关 MODVERSIONS**：GKI defconfig 默认开，但设备 `__crc_` 符号数为 0。
   `./scripts/config --file out/.config -d KGDB -d MODVERSIONS`
3. **SELinux 头要手动生成**（modules_prepare 不产）：
   `./out/scripts/selinux/genheaders/genheaders out/security/selinux/flask.h out/security/selinux/av_permissions.h`

目标树（`out-dev`，clang11 + LTO + CFI）构建命令：

```bash
make ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- O=out-dev gki_defconfig
./scripts/config --file out-dev/.config -d KGDB -d MODVERSIONS
make ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- O=out-dev olddefconfig modules_prepare
mkdir -p out-dev/security/selinux
./out-dev/scripts/selinux/genheaders/genheaders out-dev/security/selinux/flask.h \
        out-dev/security/selinux/av_permissions.h
```

**注意**：`LLVM=1` 时必须同时给 `CROSS_COMPILE=aarch64-linux-gnu-`，否则目标架构退化成 x86_64
（症状：`register 'sp' unsuitable for global register variables`）。

---

## 3. KernelSU-Next 的 11 类 5.4 兼容补丁

| # | 文件 | 问题 | 修法 |
|---|---|---|---|
| 1 | `feature/sucompat.c:8` | `linux/pgtable.h` 5.10 才有 | 版本条件：5.10+ 用新头，否则 `asm/pgtable.h` |
| 2 | `sucompat.c:101/142` | `strncpy_from_user_nofault` 5.10 才有 | 5.4 用 `strncpy_from_user` |
| 3 | 新建 `include/kernel_compat_54.h` | 一批 nofault API 缺失 | `<5.8`：`copy_to_kernel_nofault=probe_kernel_write` 等；`<5.10`：`*_from_user_nofault=*_from_user`；`security_inode_init_security_anon` 给返回 0 的桩；`TWA_RESUME/TWA_SIGNAL` 给 true |
| 4 | `Kbuild:94` | 让补丁头全局生效 | `ccflags-y += -include $(KSU_KERNEL_DIR)/include/kernel_compat_54.h` |
| 5 | `infra/seccomp_cache.c` | `struct action_cache` 5.10 才有 | 整文件版本闸门，5.4 给两个空函数 |
| 6 | `manager/pkg_observer.c` | `fsnotify_ops` 签名 5.9 变 | Kbuild 去掉该目标；头文件给 no-op |
| 7 | `policy/allowlist.c` | `task_work_add` 第三参 5.9 起 | 靠补丁头的 TWA 宏；补 `linux/sched/task.h` |
| 8 | `policy/app_profile.c` | `seccomp.filter_count` 5.9 才有 | 包 `#if >= 5.9` |
| 9 | `selinux/rules.o,sepolicy.o,feature/selinux_hide.o` | 5.5 重构了 `selinux_state` | **整体从 Kbuild 移除**；头文件给 inline no-op。**理由**：GhostLock 把 SELinux 打成 permissive，KSU 在 permissive 下照样能 su，只损失 SELinux 隐藏/伪造 |
| 10 | `sulog/event.c:5` | `linux/minmax.h` 5.10 才有 | 版本条件换 `linux/kernel.h` |
| 11 | `supercall/dispatch.c` | `tasklist_lock` 等未声明 | 补 `#include <linux/sched/signal.h>` |

补丁脚本在 `ghostlock/patch_*.py`，可重放。**注意**：`win_bash` 会展开 `$(...)`，
写 Kbuild 时要用 Python 脚本 + `chr(36)` 拼 `$`（`ghostlock/patch_kbuild.py`）。

编译命令：

```bash
cd /home/builder/ksunext/kernel
make -C /home/builder/kernel-54/out-dev M=$PWD src=$PWD ARCH=arm64 LLVM=1 \
     CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m \
     KCFLAGS="-std=gnu11" modules
```

- `KCFLAGS=-std=gnu11`：5.4 默认 gnu89，KSU 用了 `for (int i=...)`。
- 交叉 gcc 编出来的 ko **不能用**：无 CFI 元数据，加载即 panic（见第 5 节）。

---

## 4. 设备 `struct module` 布局（决定性发现）

源码树（5.4.302）的 `struct module` 是 `0x380`，设备是 `0x3c0`。差异由 vivo 补丁造成。
**反汇编设备内核得到权威偏移**（`ghostlock/ota/neo5s.elf`）：

| 字段 | 源码 | 设备 | 证据 |
|---|---|---|---|
| `init` | 0x178 | **0x188** | `do_init_module`：`ldr x0,[x19,#392]` |
| `core_layout` | 0x180 | **0x1c0** | `module_enable_ro`：`ldr x0,[x19,#448]` |
| `init_layout` | 0x1d0 | **0x210** | 同上：`ldr x0,[x19,#528]` |
| `kallsyms` | 0x268 | **0x2a8** | `do_init_module`：`add x8,x19,#0x2b0` |
| `core_kallsyms` | 0x270 | **0x2b0** | 同上 |
| `exit` | 0x338 | **0x378** | 由 rela 表实测 |
| 总大小 | 0x380 | **0x3c0** | — |

**映射公式**：`init` 前插 16 字节，`init` 之后、`core_layout` 之前插 48 字节：

```
new[0x000:0x178] = src[0x000:0x178]
new[0x178:0x188] = 0 × 16
new[0x188:0x190] = src[0x178:0x180]   # init
new[0x190:0x1c0] = 0 × 48
new[0x1c0:0x3c0] = src[0x180:0x380]
```

`.rela.gnu.linkonce.this_module` 的 `r_offset` 同步改：`0x178 → 0x188`、`0x338 → 0x378`。

实现：`ghostlock/elf_patch_dev.py`（纯 Python 重写 ELF：重建 section header、平移
`sh_offset`/`e_shoff`、改 vermagic、删 `import_ns`）。**不用 objcopy**——
NDK objcopy 对含 `SHN_XINDEX` 的小模块产坏文件，GNU objcopy 会吞掉 `.rela`（会导致模块无法加载），
clang11 objcopy 没有 `--update-section`。

---

## 4.1 设备 `struct task_struct` 布局（v54 实证，2026-12-01）

**这是阻塞所有 KSU 功能的关键差异**：源码树（5.4.302，甚至用设备 `/proc/config.gz` 重建的
`out-dev2`）里 `task_struct` 的 `cred` 在 `0x740`，设备在 `0x848`。模块里所有内联的
`current->xxx` 全部错位，导致 `ksu fd installed: 7 for pid 0`、`setup ksu cred failed`、
`copy_to_user` 失败（`access_ok` 走 `thread_info.addr_limit`）。

### 反汇编定位到的设备偏移（`ghostlock/ota/neo5s.elf`）

| 字段 | 设备 | 我们的源码树 | 证据（设备反汇编） |
|---|---|---|---|
| `thread_info.addr_limit` | 0x40 | 0x08 | `do_exit`：`str x8,[x19,#64]`（KERNEL_DS） |
| `thread_info.preempt_count` | 0x50 | 0x18 | `do_exit`：`ldr w8,[x19,#80]` + `tst #0x1fff00`（in_interrupt） |
| `state` | 0x60 | 0x28 | `wake_up_new_task`：`str xzr,[x20,#96]` |
| `prio` / `static_prio` | 0xb4 / 0xb8 | 0x7c / 0x80 | pr.c 活体验证（rt_mutex_adjust_pi） |
| `sched_class` | 0xc8 | 0x90 | `wake_up_new_task`：`ldr x8,[x20,#200]` |
| `se` | 0x100 | 0xc0 | `sched_fork`：`str x8,[x19,#304]`（`se.group_node`=+48） |
| `dl` | 0x420 | 0x318 | `sched_fork`：`add x8,x19,#1056`；`__getparam_dl`：`ldr x8,[x0,#1080]`（dl_runtime=+24） |
| `mm` | 0x5e0 | 0x4d8 | `do_exit`：`ldr x0,[x19,#1504]` → `sync_mm_rss` |
| `pid` / `tgid` | 0x690 / 0x694 | 0x588 / 0x58c | `do_exit` 的 idle 检查：`ldr w8,[x19,#1680]` |
| `real_parent` | 0x6a0 | 0x598 | `__arm64_sys_getppid`：`ldr x0,[x8,#0x6a0]` |
| `thread_pid` | 0x6f8 | 0x5f0 | `__task_pid_nr_ns`：`ldr x8,[x21,#1784]` |
| `real_cred` / `cred` | 0x840 / 0x848 | 0x738 / 0x740 | `__arm64_sys_getuid`：`ldr x8,[x8,#2120]` 再 `ldr w8,[x8,#4]` |
| `comm` | 0x858 | 0x750 | v54 内存 dump 里 `"absmod"` 字面量 |
| `files` | 0x878 | 0x770 | `get_unused_fd_flags`：`ldr x8,[x8,#2168]` |
| `alloc_lock` | 0x918 | 0x810 | `__set_task_comm`：`add x21,x0,#2328` |
| `pi_waiters` / `pi_blocked_on` | 0x928 / 0x940 | 0x820 / 0x838 | pr.c 活体验证（remove_waiter） |

### 差异的两处插入点（已定量）

1. **`struct thread_info` 前面多 0x38 字节**（vivo 在 `flags` 与 `addr_limit` 之间塞了 56 字节）：
   `thread_info` 从 40(0x28) 变成 96(0x60)，于是 `state` 之后全部 +0x38。
2. **`struct sched_task_group *` 之后、`struct sched_dl_entity dl` 之前多 0xc8 字节**
   （`se` 的 64 字节对齐又贡献 0x8，合计相对源码 +0x108）。`dl` 及其之后全部 +0x108。

实现：`ghostlock/patch_dev_layout.py` 改两处头文件——

```c
/* arch/arm64/include/asm/thread_info.h */
unsigned long flags;
unsigned long __vivo_pad_ti[7];   /* +56，让 addr_limit 落在 0x40 */
mm_segment_t addr_limit;

/* include/linux/sched.h（sched_task_group 之后、dl 之前） */
unsigned char __vivo_pad_dl[0xc8];   /* 让 dl 落在 0x420 */
```

### 实证：v54 设备内存 dump（`ghostlock/run_v54.log`）

`ghostlock/tdump.c` 编成模块，用 GhostLock 拿 root 后 `insmod`，把 `current` 起的 8KB
原样 dump 到 `/data/local/tdump.txt`（模块本身不碰任何 task 字段，所以不受布局影响）。
结果**逐字段命中**：

```
CUR=ffffffbc2d08a300
state 0x60 = 0            flags 0x74 = 4194560      prio 0xb4 = 120
comm 0x858 = "absmod"      pid/tgid 0x690/0x694 = 14046/14046
real_cred 0x840 = ffffffbd3f7e7480    cred 0x848 = ffffffbd3f7e7480  (相等=RUNNING 无 override)
files 0x878 = ffffffbd44192680        mm 0x5e0 = ffffffbe3088b480
real_parent 0x6a0 = ffffffbc302f3480  thread_pid 0x6f8 = ffffffbdf891ad80
```

打完这两处补丁后 `pahole` 校验：`pid 1680`、`real_parent 1696`、`thread_pid 1784`、
`cred 2120`、`comm 2136`、`files 2168`、`alloc_lock 2328`、`pi_waiters 2344`、
`pi_blocked_on 2368`、`dl 1056`、`se 256`——与设备一一对齐。

> 注：`se`/`rt` 区间的插入点只影响 KSU 不使用的调度字段，不影响 `dl` 及其之后的字段，
> 因此按"`dl` 之前插入"实现是安全的。

---

## 5. CFI：真正的硬墙（以及如何破）

设备 `CONFIG_CFI_CLANG=y`、`CONFIG_CFI_PERMISSIVE` 未开 ⇒ 间接调用目标不是合法
CFI 入口就直接 `panic("CFI failure (target: %pS)")`。

机制：内核 `find_module_cfi_check()` 用 `mod->cfi_check` 判断目标，而 `cfi_check`
由 `cfi_init()` 通过 `find_kallsyms_symbol_value(mod, "__cfi_check")` 填充。
**gcc 编的模块没有 `__cfi_check` ⇒ init 一被调用就 panic。**

**hello 正对照实验（关键突破）**：

1. 写最小 `hello54.c`（`MODULE_LICENSE("GPL")`），用 clang11 + LTO + CFI 编；
2. 用 `elf_patch_dev.py` 重排 this_module 到设备布局 + 改 vermagic + 空 `__versions`；
3. GhostLock 打靶拿到 root，`insmod hello54_dev.ko`。

结果（`ghostlock/run_v15b.log`）：

```
INSMOD_RC=0
hello 20480 0 - Live 0x0000000000000000 (O)
dmesg: hello: no symbol version for module_layout
dmesg: hello54: init
/sys/module/hello/{coresize,initsize,initstate,notes,refcnt,sections,taint,uevent}
```

⇒ **clang11 + CFI + LTO 模块、设备 this_module 布局、空 __versions、改过 vermagic 全部可用。**

---

## 6. kernelsu.ko 的崩点定位（探针法）

设备 `console=null`，panic 前没有日志。做法：给 KSU 的 `core/init.c` 插入 **30 个落盘探针**
（`ghostlock/patch_probe.py`），每个探针用 `filp_open + kernel_write + vfs_fsync` 往
**`/data/local/ksu_probe.txt`** 追加一行（`/data/local/tmp` 是 tmpfs，重启即清空，不能用）。

加载器 `ghostlock/absmod.c`：root 下先把 `/proc/kallsyms` 里能查到的未定义符号改成
`SHN_ABS` + 绝对地址（绕过 `__versions`/导出表限制），再 `syscall(__NR_init_module)`。

### 6.1 崩点沿调用链逐层下沉（v19 → v29）

| 枪次 | 探针最后一行 | 结论 |
|---|---|---|
| v19/v20 | `P05 after selinux_inode_init` | 崩在 `ksu_syscall_hook_init()` |
| v22 | `P55 after find_ni_syscall_slots` | 崩在 `ksu_syscall_table_hook()` → `ksu_patch_text()` |
| v26 | `P60 patch_text enter` | 崩在 `stop_machine()` 内（回调未执行） |
| v28 | `P62 nosync enter` | 崩在 `phys_from_virt()`（init_mm 页表 walk） |
| **v29** | **`P22 after load_allow_list`** | **`ksu_patch_text` 全通**（P60→P67→P56→P06），崩点推进到 `ksu_syscall_hook_manager_init()` |

**v29 的完整探针（决定性）**：

```
P60 patch_text enter a=ffffffed2f30f268 b=8 c=1
P62 nosync enter a=ffffffed2f30f268 b=8 c=1
P63a kimage_voffset a=ffffffec8d200000 c=a210f268
P63 after phys a=a210f268
P64 after fixmap a=fffffffefe5fe268 b=a210f268
P65 after copy a=0
P66 after clear a=0
P67 after nosync a=0
P56 dispatcher installed
P06 after syscall_hook_init
P07..P22 (module_blacklist / feature_init / sulog / adb_root / lsm_hook /
         selinux_hide / shell_su_adb_only / supercalls / app_profile /
         late load branch / apply_rules / cache_sid / setup_ksu_cred /
         escape_to_root / allowlist_init / load_allow_list)
<这里 panic>
```

### 6.2 两个已解决的关键实现问题

1. **不能用内核自带的 `aarch64_insn_patch_text`。**
   5.4 `arch/arm64/kernel/insn.c` 的 `patch_map()` 对非 image 地址走
   `vmalloc_to_page()`，而 `sys_call_table` 在 `.rodata`（线性映射），
   得到 NULL 后 `BUG_ON(!page)` ⇒ 必崩（v23 实测停在同一处）。
   必须走自己的 fixmap 路径。
2. **不能用 `phys_from_virt()`（init_mm 页表 walk）。**
   本机它在 walk 里崩（v28 坐实：P62 有、P63 无）。改用设备导出的
   `kimage_voffset` 变量直算：`phy = virt - kimage_voffset`。
   实测 `kimage_voffset = 0xffffffec8d200000`，`sys_call_table` 运行时
   `0xffffffed2f30f268` ⇒ `phy = 0xa210f268`（1GB 以内的低物理地址，合理）。
   补丁脚本：`ghostlock/patch_phy_via_kimage.py`。

### 6.3 supercall 通道：kprobe 方案实测不可用（v45–v48）

`ksud` 拿 fd 的方式**不经过 sys_call_table**：`userspace/ksud/src/ksucalls.rs` 的
`init_driver_fd()` 直接 `syscall(SYS_reboot, KSU_INSTALL_MAGIC1, KSU_INSTALL_MAGIC2, 0, &fd)`，
内核侧靠 `supercall.c` 里的 **kprobe**（`reboot_kp.symbol_name = __arm64_sys_reboot`）
在 `reboot_handler_pre` 里匹配 magic，再用 `task_work_add(..., TWA_RESUME)` 装上 fd。

实测结论（全部有日志）：

| 枪次 | 结果 | 依据 |
|---|---|---|
| v45 | 模块加载成功但读不到 /proc/modules | KSU init 末尾 `setenforce(true)` 把 SELinux 翻回 Enforcing，关掉了窗口 |
| v46 | `absmod rc=0` / `init_module OK` / 模块 Live / SELinux 保持 Permissive | 补丁 `-DKSU_KEEP_PERMISSIVE`（`ghostlock/patch_keep_permissive.py`，按行号包住 `core/init.c` 248–252 行） |
| v47 | dmesg 有 `reboot kprobe registered successfully`，kstest 仍 `NO_FD`（`reboot rc=-1 errno=22`） | kprobe 注册成功 ≠ handler 被调用 |
| **v48** | 给 `reboot_handler_pre` 加**无条件** `pr_info`，用户态连调两次正确 magic 的 reboot，**探针一行都没有** | **kprobe handler 从未被调用** ⇒ 5.4.281 上这条路不可用 |

已排除三种可能：magic 传错（`kstest.c` 常量与内核一致）、符号名错（`__arm64_sys_reboot` 存在）、
函数入口错（反汇编确认第一参数就是用户 `pt_regs`）。**未查明** vivo 内核为何不触发该 kprobe。

### 6.4 直接改 sys_call_table 表项（v49–v50，进行中）

既然 tracepoint + dispatcher 路径崩、kprobe 不触发，就绕开两者：**直接把 `sys_call_table`
里 6 个表项换成自己的 wrapper**，wrapper 调 KSU 的 hook，hook 内部经 `ksu_direct_call_orig`
调回原函数（原指针在 patch 前保存到 `ksu_direct_orig[]`）。

- 抓 6 个 syscall：`setresuid` / `execve` / `execveat` / `newfstatat` / `faccessat` / **`reboot`**（reboot 用来接 supercall）。
- `ghostlock/patch_direct_hook.py`：把 `hook/syscall_event_bridge.c`(4 处)、`feature/sucompat.c`(6 处)、
  `preinit/preinit.c`(2 处) 的 `ksu_syscall_table[orig_nr](regs)` 全换成 `ksu_direct_call_orig(orig_nr, regs)`。
- `ghostlock/patch_direct_hook2.py`：在 `hook/arm64/syscall_hook.c` 末尾生成
  `ksu_direct_orig[]` / `ksu_direct_active` / `ksu_direct_wrappers[]` / `ksu_direct_hooks_init()`；
  `supercall.c` 新增 `ksu_supercall_reboot()`（用 `PT_REGS_PARM1/2/4` 取 magic，匹配则 `task_work` 装 fd）。
- `ghostlock/patch_direct_manager.py`：把 `hook/syscall_hook_manager.c` 的
  「5 行 `ksu_register_syscall_hook` + tracepoint 注册」整块包进
  `#ifdef KSU_DIRECT_TABLE_HOOK ... #else ... #endif`，direct 分支只调 `ksu_direct_hooks_init()`。

**v49 的教训（重要）**：`patch_direct_hook.py` 对 `syscall_hook_manager.c` 的替换**静默失败**
（`grep KSU_DIRECT_TABLE_HOOK` 在 manager 里为 0），导致 v49 实际仍走 tracepoint 老路、行为等同 v41。
**补丁脚本改完必须 grep 验证**，不能只看编译通过。

**v50**：修正 manager 补丁后重编（412864 B，172 个未定义符号），但这一枪**打靶在相 1 就 panic**
（`[h] #2 相1 即将 punch` → `[W] sen 相1(...)` → `PR RC=255`），absmod 根本没执行到，
所以 **direct hook 方案尚未被实测**。GhostLock 打靶本身有随机失败率（v35 也失败过），需重打。

---

## 7. 产物与验证命令

| 产物 | 说明 |
|---|---|
| `ksu-build/kernelsu_dev.ko` | 417148 B（v61 标准构建），this_module 0x3c0，vermagic `5.4.281-qgki-g00caa393cdd5 ... modversions aarch64`，174 个未定义符号 |
| `ksu-build/fixuts_dev.ko` | 77952 B，修 `init_uts_ns.name.sysname`（见 §9.4） |
| `ksu-build/hello54_dev.ko` | 正对照，76800 B，能加载并执行 init |
| `ksu-build/device_config` | 设备真实 config |

验证：

```bash
aarch64-linux-gnu-readelf -S ksu-build/kernelsu_dev.ko | grep -A1 linkonce.this_module   # 大小应是 0x3c0
aarch64-linux-gnu-objdump -s -j .modinfo ksu-build/kernelsu_dev.ko | grep vermagic
aarch64-linux-gnu-nm -u ksu-build/kernelsu_dev.ko | wc -l                                 # 178
```

---

## 8. 当前状态

| 环节 | 状态 |
|---|---|
| 编译通过（clang11 + LTO + CFI，5.4 内核树） | ✅ |
| this_module 布局匹配设备 | ✅（hello 证明） |
| 加载并跳进 init 函数 | ✅ |
| `ksu_syscall_hook_init` 全程（表 patch） | ✅（v29，kimage_voffset 方案） |
| init 完整走完 P30 | ✅（v39/v40 跳过 syscall hook 时；v55 起全开也走完） |
| 模块常驻不崩 | ✅（v40/v46/v55） |
| tracepoint + dispatcher 路径 | ❌ 生效即 panic（v41–v43） |
| reboot kprobe 接 supercall | ❌ handler 从不触发（v48） |
| **direct 表项 hook（6 项）** | ✅ v56 全装不崩，v57 起 `su` 可用 |
| **supercall fd / ioctl GET_INFO** | ✅ v55：`version=33751 flags=0x5 features=0x2714` |
| **manager 识别内核** | ✅ v58：`Crowning manager: com.rifsxd.ksunext(uid=10312)` |
| **uapi 与官方 APK 对齐（5）** | ✅ v59：红字「管理器版本 5 过低」消失 |
| **manager 调 ksud 不再被 seccomp 拦** | ✅ v61：`disabling seccomp for ksud` |
| **uts.sysname 被写坏 → ART 崩溃** | ✅ v62：`fixuts_dev.ko` 修回，超级用户列表出来 |
| 模块页 / 设置页 | ⏳ 待系统性验证（列表接口已通） |
---

## 9. 管理器全线打通（v55 → v62）

这一节记录「模块能加载」到「管理器功能可用」之间踩过的四个真问题，每个都有实测证据。

### 9.1 direct 表项 hook：从 1 项扩到 6 项

`ksu_syscall_hook_init` 的 tracepoint 路线在 5.4 上生效即 panic（§6.1），最终走的是**直接改 `sys_call_table` 表项**：

| NR | 名字 | wrapper |
|---|---|---|
| 147 | setresuid | `ksu_w_setresuid` |
| 221 | execve | `ksu_w_execve` |
| 281 | execveat | `ksu_w_execveat` |
| 79 | newfstatat | `ksu_w_newfstatat` |
| 48 | faccessat | `ksu_w_faccessat` |
| 142 | reboot | `ksu_w_reboot`（supercall 通道，**不能省**） |

补丁脚本 `ghostlock/patch_direct6.py`；表项 patch 用 `kimage_voffset` 求物理地址（§6.2），**不能用 `phys_from_virt`，也不能用内核自带 `aarch64_insn_patch_text`**（5.4 的 `patch_map` 对 .rodata 走 `vmalloc_to_page` 会 BUG_ON）。

v56 实测：`direct: hooked nr=147/221/281/79/48/142` 六条全成功，模块不崩。

### 9.2 seccomp：管理器根本不走 `/system/bin/su`

**症状**：超级用户页永远转圈，logcat 反复
`KernelSU driver install syscall was blocked by seccomp` → `could not retrieve kernelsu driver fd` → `fetchAppList failed`。

**根因**：管理器（libsu）是**直接 exec 自己的 `lib/arm64/libksud.so`**，不经过 `sucompat` 的 `/system/bin/su` 路径，因此没有 `escape_with_root_profile()` 里的 `disable_seccomp()`，也没继承 `[ksu_driver_su]` fd；ksud 只能回退到 `reboot` magic syscall 取 fd，而这个 syscall 被 App 继承自 zygote 的 seccomp filter 挡住。

**修法**（`ghostlock/patch_ksud_seccomp.py`）：
1. `kernel/policy/app_profile.c`：`static void disable_seccomp(void)` → `void ksu_disable_seccomp(void)`，同步改调用点；
2. `app_profile.h` 导出声明；
3. `feature/sucompat.c` 在拿到 `filename_user` 之后、判断 `su_path` 之前，用 `strncpy_from_user` 取路径，命中 `strstr(kpath, "ksud")` 就 `ksu_disable_seccomp()`。

v61 实测：dmesg 每次启动管理器刷出
`KernelSU: exec of /data/app/~~.../lib/arm64/libksud.so: disabling seccomp for ksud`，
logcat 里三类错误全部消失，ksud 的 `Su / Install / Module / Susfs` 子命令全部正常返回。

### 9.3 uapi 对齐（红字「管理器版本 5 过低」）

WSL 里 `~/ksunext` 是 master（`v3.4.2-396-g86be765e`，`KERNEL_SU_UAPI_VERSION = 6`），
而上游只发布 tag 的 APK（33355，uapi 5），**没有 uapi 6 的 APK**。
`uapi/supercall.h` 里 5→6 只新增 `KSU_IOCTL_LOOKUP_SYMBOLS` 与 `KSU_GET_INFO_FLAG_PREINIT`，管理器侧完全不用，
所以用 `ghostlock/patch_uapi5.py` 把内核侧改回 **5**，与官方 APK 严格对齐（v59 实测红字消失）。

### 9.4 ★ uts.sysname 被 GhostLock 写坏（最隐蔽的一个）

**症状**：seccomp 修好后列表仍转圈，logcat 里管理器 fork 出的 root shell 直接 abort：

```
F com.rifsxd.ksunext:root:0: Check failed: strcmp(uts.sysname, "Linux") == 0
                              (strcmp(uts.sysname, "Linux")=-238, 0=0)
F Fatal signal 6 (SIGABRT) in tid .ksunext:root:0
    backtrace: libartbase.so art::IsKernelVersionAtLeast(int,int)+764
               libart.so   _GLOBAL__sub_I_mark_compact.cc
```

**根因（实测坐实）**：GhostLock 打靶会把 `init_uts_ns.name.sysname` 写坏成 `"Linu" + 0x01`：

```
$ adb shell uname -s
Linu          # 少一个 x，第 5 字节是 0x01
```

pr 自己的日志也留了证据：`[H] 结束 ... 最终 sysname=4c696e7501000000...`（`4c 69 6e 75` = "Linu"，然后 `01`）。
ART 启动时 `IsKernelVersionAtLeast()` 的 `CHECK(strcmp(uts.sysname,"Linux")==0)` 直接 abort，
所以 **libsu 的 root shell 起不来 → 列表永远是空的 → 页面转圈**。
同一原因也解释了之前 `artd`（dexopt）的 349 条同款 abort。

**修法**：`ghostlock/fixuts.c` 编成 `fixuts_dev.ko`，init 里

```c
struct new_utsname *n = &init_uts_ns.name;
/* 打印 before / bad 标志 */
memset(n->sysname, 0, sizeof(n->sysname));
memcpy(n->sysname, "Linux", 5);
/* 打印 after */
return -EINVAL;   /* 修完即退出，不常驻、不占模块槽 */
```

打靶后由 root 侧的 `absmod` 加载一次即可（`post_ksu_check10.sh`），dmesg 输出
`fixuts: before=[Linu] bad=1` / `fixuts: after=[Linux]`，`uname -s` 立刻恢复 `Linux`。

> **纪律新增：每一枪打靶之后都必须跑一次 fixuts**，否则管理器、artd、以及任何依赖 uname 的进程都会崩。
> 这是一次性修复（每次 boot 一次），不需要常驻模块。

### 9.5 v61/v62 实测证据

| 检查 | 结果 |
|---|---|
| `absmod rc` | 0，`resolved from kallsyms: 174/174`、`init_module OK` |
| `/proc/modules` | `kernelsu 442368 0 - Live` |
| kstest | `ioctl rc=0 version=33751 flags=0x5 features=0x2714 uapi=5` |
| `su -c id` | `uid=0(root) ... CapEff 3fffffffff` |
| logcat `:root:0` | `Using CollectorTypeCC GC` → `load cost: 660` → `System.exit called, status: 0`（不再 SIGABRT） |
| 超级用户页 | 列出全部已安装 App（百度 / 哔哩哔哩 / 部落冲突 …），点进 App Profile 可打开「超级用户」开关 |

### 9.6 ★ su 授权模型：shell 域免授权（Toolbox 架构的基础）

**结论先行**：**首次提权、每次开机提权，都不需要管理器手动授权，也不会弹窗。**
我们的链路是 `Toolbox(App) → Shizuku UserService(uid 2000) → su -c`，请求 su 的
进程 uid 恒为 **2000（shell）**，而 KernelSU-Next 对 shell 有硬编码短路。

**源码依据**（WSL `/home/builder/ksunext`，即 v3.4.2 现用源码树）：

```c
/* kernel/core/init.c:104-108 */
bool allow_shell = true;                  // CONFIG_KSU_DEBUG 与普通分支都是 true
module_param(allow_shell, bool, 0);       // 加载时不传参也默认 true
/* kernel/core/init.c:160 */
if (allow_shell) pr_alert("shell is allowed at init!");
```

```c
/* kernel/policy/allowlist.c:261   __ksu_is_allow_uid() */
if (forbid_system_uid(uid)) return false;
if (unlikely(is_uid_manager(uid))) return true;              // 管理器自己永远放行
if (unlikely(allow_shell) && uid == SHELL_UID) return true;  // ★ shell 直接放行，不查 allow_list
... 之后才查 allow_list / 计数 / 回调 ...
```

```c
/* kernel/policy/allowlist.c:349   ksu_get_root_profile() */
if (unlikely(allow_shell && uid == SHELL_UID)) goto use_default;   // shell 拿默认 root profile
```

即：**`allow_shell && uid == SHELL_UID` 的请求在进入 allowlist 判定之前就返回 true**，
既不写 `/data/adb/ksu/allowlist`，也不走管理器弹窗通道。

**实测对照**（v61/v62 至今全部一致）：

| 调用方 | uid | 结果 |
|---|---|---|
| UserService（shell 域）`su -c id` | 2000 | 直接 `uid=0(root)`，无弹窗，管理器「超级用户」列表仍为 0 |
| 若 Toolbox 自己在 App 域 exec su | 103xx | 会弹「要允许 Neo5S Toolbox 使用超级用户吗」，等待用户点按 |

**三个前提（缺一不可）**

1. **su 请求必须来自 shell 域**。这是架构约束：Toolbox 只负责发指令，
   所有 root 操作一律交给 UserService（`u:r:shell:s0`）执行。
   ⇒ **刻意不给 Toolbox 申请 App 域 root**，既是安全边界，也避免在管理器里留下授权记录。
2. **`allow_shell=1`**。默认已是 true，加载时仍显式传 `allow_shell=1`，
   防止被其它模块参数或后续补丁改掉。
3. **`/system/bin/su` 可达**。由 sucompat 把 execve 重定向到 `/data/adb/ksud`，
   这也是为什么设备上没有真正的 `su` 二进制、`su -c id` 却能用。

**什么时候才真的需要管理器授权**

- Toolbox 自己在 App 域直接 `Runtime.exec("su")`（应避免）；
- 给第三方 App 授权 root（走管理器 UI 或写 allowlist）；
- 有人把 `allow_shell` 改成 0（shell 也退化成需要 allowlist）。

**附带修正一个旧误判**：§9.2 之后曾把「超级用户页为空 / 转圈」归因为 `u:r:ksu:s0`
上下文缺失。真实原因是 **我们的 su 请求根本没进 allowlist**——shell 走短路，
管理器自然没有可展示的记录。列表为空 ≠ 授权失败，判据应改为
`su -c id` 是否返回 `uid=0` 且 `CapEff=3fffffffff`。

**对 App 设计的硬约束**：状态机里「S2 有 root」的探测（§docs/07）必须
**经 UserService 执行 `su -c id`**，不能在 Activity 里直接调 su；否则每次首次提权
都要多一次人工点按，且管理器会多出一条授权记录。
