# AGENTS.md —— 这个目录是一个自包含部署包

**包根 = 本文件所在目录。** 无论这个包被解压到哪里（中文目录、带空格的目录、U 盘、别的盘符都一样），
下面三条都成立：

1. 要部署，读并严格照做：本目录的 `SKILL.md`（就在包根第一层，不用进子目录找）。
   - 它是包内 skill，**不要复制到 `~/.dsh/skills/`**：`deploy/` 与 `assets/` 都是相对本包根定位的。
   - 如果用户是把 `SKILL.md` 的路径贴给你的，它的 §0.0 会教你确认包根（本文件所在目录就是）。
2. 人类操作者可以双击 `activate.cmd`（Windows）或跑 `python activate.py`（Linux/macOS，需系统 python3）。
3. 想直接跑、不经过 Agent：`python activate.py`（在包根下执行）；bash 环境也可 `bash deploy/run-all.sh`。

**依赖已经自带，不需要安装任何东西**：`runtime/python` 是 Python 3.12 embeddable，`runtime/platform-tools/adb.exe` 是 adb 37.0.3。
Windows 上 `activate.cmd` 会优先用包内 python，所以**不要求 Git Bash、不要求系统 Python**。
Win10/11 的 ADB 驱动用系统 inbox 的 `winusb.inf` 即可；只有老系统 / 进 9008 才需要双击 `runtime\drivers\vivo_usb_driver_2022.exe`。

硬约束（本包所有脚本都已内置）：
- 不刷写任何分区；只利用内存漏洞 + `init_module` + `/data` 下的文件。
- 一次开机只打一枪；入口检测到本 boot 已打靶会自动重启重来。
- 内核必须正好是 `5.4.281-qgki-g00caa393cdd5`，否则脚本直接拒绝。

成功判据（脚本最后会打印）：`kernelsu=1`、`zygote64: so=3 libz=3`、`system_server: so=3 libz=3`。
