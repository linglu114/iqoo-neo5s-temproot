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
I/VectorNativeDaemon Disable dex2oat wrapper
```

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

- 「系统状态」页：**SELinux 策略 = 已加载 ✅**、**系统框架 = 已注入 ✅**、Dex 优化器包装 = ⚠ SELinux 处于宽容模式。
- 首页：**「Vector 异常」** + 2.1 (3073) · API 101。
  - 原因：manager 判定的健康检查里 Dex 优化器包装一项失败（SELinux permissive），不是框架本身没注入。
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

1. **Dex 优化器包装不可用**：SELinux 是 permissive（GhostLock 打靶所需 + KSU 偏好），Vector 判定该功能不可用。只影响依赖 dex2oat hook 的模块/隐藏能力，普通 Java hook 模块不受影响。
2. **模块 API 102 vs 框架 API 101**：设备上已有的 Fake Location 2.1.6 声明 API 102，框架报 libxposed API 101。API 向后兼容由 libxposed 保证，但需实测。
3. **daemon 依赖 runcon 手动起**：没有接入 KSU 的 post-fs-data/service 自动流程（vivo init 限制 `ctl.start` + SELinux 域问题），每次重启需要手动跑一次 daemon 脚本。

## 7. 复现脚本

- `ghostlock/zz_swap_lsp222.sh` — 换装/清理 LSPosed 系列模块（LSPosed/Vector 通用）
- `ghostlock/zz_lsp222_apply.sh` — 手动合并 + zygisk 重扫 + 软重启
- `ghostlock/chk_lsp_state.sh` — 状态检查（znctl、cli status、进程）
