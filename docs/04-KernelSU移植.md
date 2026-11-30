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

**实测探针输出（v19/v20）**：

```
P01 enter
P02 prepare_creds called
P03 before symres
P04 after symres
P05 after selinux_inode_init
<这里 panic>
```

对应 `~/ksunext/kernel/core/init.c`：

```c
177:  KSU_P("P05 after selinux_inode_init");
184:  ksu_syscall_hook_init();          // ← 崩在这一句
185:  KSU_P("P06 after syscall_hook_init");
```

⇒ **`ksu_syscall_hook_init()` 是当前唯一阻塞点**（声明在 `hook/syscall_hook.h:50`）。

---

## 7. 产物与验证命令

| 产物 | 说明 |
|---|---|
| `ksu-build/kernelsu_dev.ko` | 412064 B，this_module 0x3c0，vermagic `5.4.281-qgki-g00caa393cdd5 ... modversions aarch64`，178 个未定义符号 |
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
| init 走到 P05 | ✅ |
| init 走到 P06（`ksu_syscall_hook_init` 返回） | ❌ **panic** |
