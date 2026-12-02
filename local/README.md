# local/ —— 本机专用入口（不公开、不分发）

这里的东西**只属于这台 PC**：写死了本机的 adb 路径、手机序列号、仓库内 assets 路径。
它不会被打进 Release 包（`deploy/dev/make-release.sh` 只拷 `deploy/` + `assets/` + `SKILL.md` 等），也不该被拷到别的机器跑。

## 用法

| 命令（cmd） | 命令（bash） | 做什么 |
|---|---|---|
| `local\run.cmd status` | `bash local/run.sh status` | 只读探测：型号 / 固件 / 内核 / boot_id / KSU / 模块 / App |
| `local\run.cmd run` | `bash local/run.sh run` | 一条龙：预检 → boot 闸门 → 装两个管理器 → 投放资产 → 段 A → 段 B |
| `local\run.cmd fresh` | `bash local/run.sh fresh` | 真·全新：清 `/data/adb` + 卸四个 App + 重启，然后 run |
| `local\run.cmd clean` | `bash local/run.sh clean` | 只清空，不打靶 |
| `local\run.cmd recover` | `bash local/run.sh recover` | KSU 还在、Vector 失效时重建注入（不重打靶） |

额外参数原样透传，例如 `local\run.cmd run --retry=1`、`--no-managers`、`--fresh`。

## 它到底调了什么

薄封装，真正逻辑都在 `deploy/ne5s.py`（Release 包与仓库共用同一份）：

- `status` → `python deploy/ne5s.py probe`
- `run` → `python deploy/ne5s.py all`
- `clean` → `python deploy/ne5s.py reset`
- `fresh` → `reset` 然后 `all`
- `recover` → `python deploy/ne5s.py recover`

解释器与 adb 优先用仓库自带的：`deploy/runtime/python/python.exe`、`deploy/runtime/platform-tools/adb.exe`；
没有才退回 PATH。默认序列号 `34493389160027Q`（可用 `SERIAL=` 覆盖）。

## 判据（与 Release 一致）

成功 = `kernelsu=1`、`zygote64: so=3 libz=3`、`system_server: so=3 libz=3`，最后一行 `全流程成功`。
日志在 `deploy/.work/run_<时间戳>/`。

## 两个体验细节

- 手机没授权 adb 时（`adb devices` 显示 `unauthorized`），`run.cmd` 会在开头提示、`ne5s.py` 也会打印「📱 请在手机上授予 adb 权限」并继续等；手机上勾「一律允许」→「允许」即可。
- 结束时默认停在「请按任意键退出」，窗口不会一闪而过。自动化调用请先 `set NEO5S_NO_PAUSE=1`（cmd）或 `export NEO5S_NO_PAUSE=1`（bash）。

## 别忘了

- 一次开机只能打一枪；本 boot 已打靶脚本会自动重启再打（约多 40 秒）。
- 注入阶段会让 zygote 重启一次（App 会退出、屏幕闪一下），这是正常流程。
- 不刷写任何分区。
