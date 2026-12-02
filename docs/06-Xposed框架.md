# 06 — Xposed 框架（Vector v2.1）：从「未激活」到「系统框架已注入」

> 目标：在 KSU + Zygisk Next 之上让 Xposed 框架真正注入 system_server。
> 硬约束：**不刷写任何分区**（m01628）。
> 最终结果：**Vector v2.1 (3073) 成功** —— SELinux 策略已加载 ✅、系统框架已注入 ✅。

## 1. 版本横评（这一路的死路与活路）

| 版本 | libdaemon（daemon.apk 内） | zygisk so | 结果 |
|---|---|---|---|
| LSPosed v1.9.2 (7024) | — | — | Android 14 上框架不工作（管理器显示「未安装」） |
| LSPosed v1.11.0 (7209) | — | liblspd.so **433688 B** | so 在 **system_server** 里崩：pc 0x3b294 是 JNI 表调用 `blr x8`（`[env]+0x728`），拿到错误 JNIEnv |
| LSPosed v2.2.2 (7954) | libdaemon.so **972240 B** | libframework.so 1243240 B | so 注入正常；daemon 崩在 **linker64 .data.rel.ro**（pc 0x15b598，SEGV_ACCERR） |
| Vector v2.2 (3080) | libdaemon.so | libzygisk.so 1237608 B | 同 v2.2.2 同代，daemon 连不上 bridge |
| **Vector v2.1 (3073)** | libdaemon.so **549560 B** | libzygisk.so **1237608 B** | **成功：daemon 不崩、so 注入、框架已注入** |

结论：**v2.x 代 so（约 1.2 MB）能注入；v1.11.0 的 so（433 KB）在 system_server 崩；v2.1 的 daemon（550 KB）不崩 linker64，v2.2.x 的（972 KB）崩。**

## 2. 安装流程（v2.1）

```sh
# 1) 清旧
kill -9 $(pidof lspd) 2>/dev/null
rm -rf /data/adb/modules/zygisk_lsposed /data/adb/modules/zygisk_vector \
       /data/adb/modules_update/zygisk_lsposed /data/adb/modules_update/zygisk_vector

# 2) 安装（ksud 装完是 pending 状态）
adb push Vector-v2.1-3073-Release.zip /data/local/tmp/v21.zip
su -c '/data/adb/ksud module install /data/local/tmp/v21.zip'

# 3) 手动合并（不用重启）
mkdir -p /data/adb/modules/zygisk_vector
mv /data/adb/modules_update/zygisk_vector/* /data/adb/modules/zygisk_vector/
rmdir /data/adb/modules_update/zygisk_vector
rm -f /data/adb/modules/zygisk_vector/update

# 4) Zygisk 重扫（换模块后必须做，否则 zygiskd 用旧缓存）
/data/adb/modules/zygisksu/bin/zygiskd stop
mv /data/adb/zygisksu/modules_info /data/adb/zygisksu/modules_info.old
nohup sh /data/adb/modules/zygisksu/post-fs-data.sh > /data/local/tmp/zn.log 2>&1 &
# 6 秒后 modules_info 应出现 zygisk_vector 64/32
```

## 3. 启动 daemon（决定性命令）

```sh
runcon u:r:system_server:s0 /system/bin/sh -c \
  'cd /data/adb/modules/zygisk_vector && \
   nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 \
   >/data/local/tmp/vec21.log 2>&1 &'
```

要点：
- **runcon u:r:system_server:s0**：绕开 servicemanager 的 userspace SELinux 检查（否则 bind service 被拒）。
- **cd 到模块目录**：daemon 用 `framework/` 相对路径。
- 启动前清 `/data/adb/lspd/{config,log,log.old,lock,monitor,zn_monitor,.cli_sock}`。

daemon 日志（`/data/adb/lspd/log/verbose_*.log`）正常时：
```
I/VectorDaemon  Vector daemon started: lateInject=false, proxy=serial
I/VectorDaemon  Version 2.1 (3073) commit b09a9787-JingMatrix-Vector
I/VectorDex2Oat Detected /apex/com.android.art/bin/dex2oat32 -> Assigned Index 0
I/VectorDex2Oat Detected /apex/com.android.art/bin/dex2oat64 -> Assigned Index 2
I/VectorLogcat  Logcat daemon starting
I/VectorNativeDaemon Enable dex2oat wrapper
I/VectorNativeDaemon Dex2oat wrapper daemon start
```

> **原版**这里还会紧跟一行 `Disable dex2oat wrapper`（permissive 下主动卸载），导致 manager 判「Dex 优化器包装不可用」。
> 打过 §8 的补丁后**不再出现** `Disable`，mount 保持。

## 4. 软重启（让 zygote 加载框架 so）

vivo 禁用了 `ctl.restart zygote` / `stop zygote`（SELinux 限制），有效做法：

```sh
kill -9 $(pidof system_server)
```

system_server 死后 zygote 重新 exec，init 重启 zygote，zygiskd 注入新 zygote，Vector so 随之进入 system_server。
约 60–90 秒恢复（`sys.boot_completed=1`）。**daemon 是独立进程，软重启不杀它**；内核模块、SELinux permissive、/data 状态全部保留。

验证：
```sh
znctl status        # zygote_states:2、inject_state:1、modules64:1,zygisk_vector
/data/adb/lspd/cli status   # Framework Version: 2.1 / Version Code: 3073
```

## 5. manager 状态（实测截图）

- （修复前）「系统状态」页：SELinux 策略 = 已加载 ✅、系统框架 = 已注入 ✅、Dex 优化器包装 = ⚠ SELinux 处于宽容模式；首页显示「Vector 异常」。
- **（修复后，见 §8）「系统状态」页三项全绿：SELinux 策略 ✅ / 系统框架 ✅ / Dex 优化器包装 = 「支持」✅；首页显示「Vector 已激活」。**
  - manager 与框架版本必须一致（都是 2.1 (3073)），否则也会显示异常 —— `pm install -r -g /data/adb/modules/zygisk_vector/manager.apk` 覆盖。
- 模块页：能读列表、能启停、能选作用域 ⇒ **manager ↔ daemon 通信正常**（虽然首页显示异常）。

## 5.1 实测验证（软重启后）

- `znctl status`：`zygote_states:2` / `inject_state:1` / `modules64:1,zygisk_vector` / **`modules_with_issue:0`**（无问题模块）。
- `/data/adb/lspd/cli status`：`Framework Version: 2.1` / `Version Code: 3073` / **`Enabled Modules: 1`**（Fake Location 已启用）。
- `grep -c vector /proc/$(pidof system_server)/maps` = **3** ⇒ 框架 so 已注入 system_server。
- `grep -iE 'fake|yinshibai' /proc/$(pidof system_server)/maps` 有两段 `r--s ... /data/app/.../com.yinshibai.location-.../base.apk` ⇒ **Xposed 模块 Fake Location 的 APK 已被加载进 system_server 进程**（模块注入生效的直接证据）。
- 模块作用域含 System Framework（system_server）、Android 系统、LocationServices、NFC 服务、一体化位置信息、电话、蓝牙（Fake Location 自己请求的）。

结论：**框架注入 + 模块加载链路已打通**；Fake Location 的实际定位效果需在 App 内设置假位置后验证（模块本身不写日志，`modules_*.log` 只有 `----part 1 start----`）。

## 6. 当前已知限制

1. ~~Dex 优化器包装不可用~~ → **已修复**，见 §8。
2. **模块 API 102 vs 框架 API 101**：设备上已有的 Fake Location 2.1.6 声明 API 102，框架报 libxposed API 101。API 向后兼容由 libxposed 保证，但需实测。
3. **daemon 依赖 runcon 手动起**：没有接入 KSU 的 post-fs-data/service 自动流程（vivo init 限制 `ctl.start` + SELinux 域问题），每次重启需要手动跑一次 daemon 脚本。
4. **补丁后的 daemon.apk 在重装模块时会被覆盖**：`ksud module install` 会用 zip 里的原始 daemon.apk，需重新执行 `ghostlock/install_dex2oat_patch.sh`。

## 7. 复现脚本

- `ghostlock/zz_swap_lsp222.sh` — 换装/清理 LSPosed 系列模块（LSPosed/Vector 通用）
- `ghostlock/zz_lsp222_apply.sh` — 手动合并 + zygisk 重扫 + 软重启
- `ghostlock/chk_lsp_state.sh` — 状态检查（znctl、cli status、进程）
- `ghostlock/build_dex2oat_patch.sh` — **从原始 daemon.apk 一键复现 Dex 优化器包装修复**（decode → patch → build → zipalign）
- `ghostlock/patch_dex2oat_perm.py` — smali 置空 `Dex2OatServer.d()V`
- `ghostlock/install_dex2oat_patch.sh` — 部署 patch 后的 daemon.apk 并重启 daemon
- `ghostlock/chk_wrapper_use.sh` — 验证 wrapper 是否真被调用（daemon 日志 + logcat dex2oat）

## 8. 修复「Dex 优化器包装不可用」（patch daemon.apk）

### 8.1 根因（源码 + 实测）

`daemon/src/main/kotlin/org/matrix/vector/daemon/env/Dex2OatServer.kt` 的 `onSelinuxEvent()`：

```kotlin
val enforcing = 读 /sys/fs/selinux/enforce == '1'
when {
    !enforcing -> {                                        // ← 我们走这里（permissive）
        if (compatibility == DEX2OAT_OK) doMount(false)    // 主动 umount wrapper
        compatibility = DEX2OAT_SELINUX_PERMISSIVE         // 状态置 3
    }
    ...
}
```

这是作者的设计：permissive 下它主动卸载 wrapper，改用 `resetprop dalvik.vm.dex2oat-flags --inline-max-code-units=0` 抑制内联（源码注释：*The wrapper and the property are alternatives, not a pair*）。

但第二步在 vivo 上失败：

```
resetprop: Failed to set dalvik.vm.dex2oat-flags: __system_property_set failed: -1
```

⇒ 两条路都断 ⇒ manager 的 `HomeViewModel` 判定 `dex2oat != DEX2OAT_OK && !dex2oatFlags` ⇒ `Dex2oatWrapperBroken` ⇒ 首页「Vector 异常」。

### 8.2 修法

把 smali 里的 `Dex2OatServer.d()V`（= `onSelinuxEvent`）**整体置空**：

```smali
.method public final d()V
    .locals 0

    .line 1
    return-void
.end method
```

这样 `start()` 里先前做的 `b(1)`（doMount(true)）不会被撤销，`compatibility` 保持 `DEX2OAT_OK(0)`。

- 方法定位：`modules/v21/dda/smali/org/matrix/vector/daemon/env/Dex2OatServer.smali`，原 `d()V` 8185 字符 / 894–1351 行。
- 同文件其它方法（供改其它行为时参考）：`f()V` = runSocketLoop（1352–1701 行，含 `u:r:dex2oat:s0` / `u:object_r:dex2oat_exec:s0` / `u:object_r:xposed_file:s0` / `u:r:installd:s0`）、`b(Z)V` = doMount、`c()Z` = notMounted、`a(String)V` / `e(IL,String)V` = 注册 dex2oat 路径与 liboat_hook。
- `VectorDaemon.smali` 1186–1281 是 `start()` 内联：SDK>=29 → `if (c()) { b(1); if (c()) { b(0); d=2 } }` → startWatching → `d()` → launch `q9(f())`。

### 8.3 一键构建

```sh
bash ghostlock/build_dex2oat_patch.sh
# [1/5] apktool decode  <- modules/v21/daemon_v21.apk
# [2/5] patch d()V        (old len 8185 -> new len 80, verify OK)
# [3/5] apktool build     -> modules/v21/dda_patched.apk (3273752 B)
# [4/5] zipalign -p 4     -> modules/v21/daemon_new_aligned.apk (3293384 B)
# [5/5] done
```

> ⚠ **源 apk CRC 损坏**：`7z t modules/v21/daemon_v21.apk` 报 `ERROR: CRC Failed : lib/arm64-v8a/libdaemon.so` 等 4 个 .so（重新 adb pull 仍如此）。
> 因此**不能**走「只替换 classes.dex」的 rewrap 路线（Python `zipfile` 会抛 `BadZipFile: Bad CRC-32`）；
> 改用 **apktool 完整重打包** —— apktool 能容忍解出正确大小的 lib，产物实测可运行。
> 注：apktool 重打包产物字节不保证每次一致（zip 时间戳），以 `zipalign -c -p 4` 通过 + 实测功能为准。

### 8.4 部署

```sh
adb push modules/v21/daemon_new_aligned.apk /data/local/tmp/daemon_new_aligned.apk
adb push ghostlock/install_dex2oat_patch.sh /data/local/tmp/
adb shell su -c 'sh /data/local/tmp/install_dex2oat_patch.sh'
```

脚本做的事：备份原 apk → 覆盖 `/data/adb/modules/zygisk_vector/daemon.apk` → chown/chmod → kill lspd → 删 `/data/adb/lspd/lock` → 用 `runcon u:r:system_server:s0` 重启 daemon。

### 8.5 验证（实测）

| 项 | 命令 | 结果 |
|---|---|---|
| 日志不再卸载 | `grep -E "dex2oat wrapper" /data/adb/lspd/log/verbose_*.log` | 只有 `Enable dex2oat wrapper` / `Dex2oat wrapper daemon start`，**无 Disable** |
| wrapper 已挂 | `grep -c dex2oat /proc/mounts` | **2**（dex2oat32 / dex2oat64 均 bind mount） |
| manager 状态 | 系统状态页 | 三项全绿，Dex 优化器包装 = **支持**；首页 = **已激活** |
| wrapper 真在跑 | `cmd package compile -m verify -f com.rifsxd.ksunext` | `Success`；logcat 见 `I VectorDex2Oat: Parsed item: [compiler-filter:verify]` / `Spoofing cmdline: Original size 935 -> New size 929` / `Store size set to 3508` → `artd: dex2oat returned code 0` → `ArtService: Dexopt result ... status=PERFORMED` |

截图：`docs/img/vec_status_fixed.png`（系统状态三项全绿）、`docs/img/vec_home2.png`（Vector 已激活）。

### 8.6 注意

- 补丁只改 `d()V`，`runSocketLoop`（f）与 mount 逻辑都没动；dex2oat:s0 / dex2oat_exec 的 SELinux 权限在 permissive 下不拦。
- 重装/升级模块会覆盖 `daemon.apk`，需重新执行 §8.4。
- `/data/adb/lspd/log` 目录 0700 root，读日志必须 `su`。


## 9. 结论

**Xposed 框架在本机（iQOO Neo5S / Android 14 / 5.4.281-qgki / BL locked / 不刷写任何分区）上已完全可用**：

| 项 | 状态 |
|---|---|
| 框架注入 system_server | ✅ |
| SELinux 策略 | ✅ 已加载 |
| Dex 优化器包装 | ✅ 支持（patch `d()V`） |
| 模块加载（Fake Location 2.1.6） | ✅ 已进 system_server |
| manager | ✅ 「Vector 已激活」三项全绿 |

关键选择：**Vector v2.1 (3073)** —— v1.11.0 的 so 崩 system_server、v2.2.x 的 daemon 崩 linker64。
