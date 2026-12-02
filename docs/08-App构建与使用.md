# 08 · Android App（Neo5S Toolbox）构建与使用

> 不是所有人都守在电脑旁。`ne5s-app/` 把同一套设备端脚本包进一个 APK：
> 用 Shizuku 拿到 shell 域权限后，手机点按钮就能完成「打靶 → KernelSU → Vector」全流程。

## 1. 为什么需要 Shizuku（而不是 root）

打靶前的手机没有任何特权，App 自己只有 `u:r:untrusted_app` 域，
— 读不了 `/proc/kallsyms`（`EACCES`）
— 执行不了私有目录里的 ELF（`exec error=13`）
— 更看不到 `/system/bin/su`（它只存在于 shell 域的 mount namespace）

所以必须借一个 **uid=2000 / `u:r:shell:s0`** 的进程。Shizuku 正好提供这个：
它通过无线调试把自己以 shell 身份启动，再向授权过的 App 暴露 `newProcess` API。

> 版本必须锁 **13.5.4**：13.6.0 的 UserService 有 regression；降级前要先 `pm uninstall`，
> 否则 vivo 会以 `INSTALL_FAILED_VERSION_DOWNGRADE` 拒绝。

## 2. APK 构建

```bash
bash ghostlock/build_toolbox_apk.sh
# 产物：ne5s-app/build/toolbox-signed.apk
```

它做的事（没有 Gradle，全手工）：

1. `javac` 编译 4 个 Java 源文件（`MainActivity` / `Pipeline` / `ShizukuExec` / `ApkProvider`）
2. `d8` 把 class 转成 `classes.dex`
3. `aapt2 link` 生成资源 APK（`-A assets` 把脚本与二进制一起打进去）
4. 追加 `classes.dex` → `zipalign -f -p 4` → `apksigner sign`（`debug.keystore`）

依赖（脚本里可覆盖）：

| 变量 | 默认 | 说明 |
|---|---|---|
| `BTW` / `AJW` | `$ANDROID_HOME/build-tools/36.0.0`、`platforms/android-36/android.jar` | 编译与签名工具 |
| `JH` | `$JAVA_HOME` 或 `/d/DevEnv/Toolchains/Java/jdk-21` | JDK 17+ |
| `SHIZUKU` | `shizuku/libs` | Shizuku 的 4 个 jar（api/provider/aidl/shared） |

> `assets/` 里的二进制（`perfips`、`pr`、`absmod`、`*.ko`、模块 zip、管理器 APK）不进 git，
> 打包前从 Release 包或 `deploy/00-fetch-assets.sh` 取。

## 3. 九个按钮

| 按钮 | 作用 |
|---|---|
| 1 安装 Shizuku 13.5.4 | 从内置资产导出 APK 并拉起系统安装器 |
| 2 安装 KSU 管理器 | 同上（KernelSU-Next APK） |
| 3 安装 Vector 管理器 | 同上 |
| 4 检查 Shizuku | `pingBinder` + 权限 + `newProcess` 自检，判据 `[svc] serverUid=2000 selinux=u:r:shell:s0` |
| 5 环境自检 | `probe.sh`：KSU 是否加载、模块、`ss_so`/`ss_libz` |
| 6 段 A | 采样 → slide → 打靶 → KSU → zygiskd → injector → kill zygote（App 会被杀） |
| 7 段 B | 只读 `inject_result.txt` 判定 Vector 是否注入 |
| 8 崩溃后修复 | KSU 还在、Vector 失效时重建注入（不重打靶） |
| 9 清空日志 | 清屏 |

顶层状态栏（Shizuku / KSU / 模块 / Vector）点一下就会刷新，走的是 `probe.sh` 的只读输出。

## 4. 一次完整使用

1. 装 Shizuku → 开发者选项开「无线调试」→ 配对 → 回 Shizuku 点「启动」
2. 装 Toolbox，点「4 检查 Shizuku」，弹窗选「始终允许」
3. 点「6 段 A」，等 2–3 分钟（App 会自己退出，属正常）
4. 重开 Toolbox，点「7 段 B」，看到 `ss_so=3 ss_libz=3` 即成功
5. 之后每次重启手机，重复第 1、3、4 步

> 段 A 之后 framework 会软重启，**Shizuku server 会被杀掉**，需要回 Shizuku 重新点「启动」；
> 段 B 只读文件，不依赖 Shizuku。

## 5. 常见问题

| 现象 | 原因 / 处理 |
|---|---|
| 点「检查 Shizuku」只有 `binder=false` | server 没起来：先打开 Shizuku 管理器再点「启动」 |
| `[svc] binding...` 一直超时 | UserService 记录坏了，重启 Shizuku server 再试 |
| 段 A 卡在「[4/5] 打靶」 | 可能已卡死，长按电源 10 秒；下次脚本会用 boot_id 闸门拦住二次打靶 |
| 段 B 报找不到 `inject_result.txt` | injector 要 sleep 60s + 轮询，段 A 后等 2–3 分钟再点 |
| 装 APK 报 `User rejected permissions` | vivo 拦截，解锁屏幕后重试；或先关「应用安全验证」 |

## 6. 判据

| 项 | 通过 |
|---|---|
| Shizuku | `[svc] serverUid=2000 selinux=u:r:shell:s0`、`probe=__ok__` |
| 段 A | `init_module OK`、`kernelsu ... Live`、`READY_FOR_B=1` |
| 段 B | `ss_so=3 ss_libz=3`、`Framework Version: 2.1 / Version Code: 3073` |

*相关：`docs/07-全链路流程.md`（时序与踩坑）、`deploy/README.md`（PC 端等价流程）*
