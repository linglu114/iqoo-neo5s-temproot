# AGENTS.md —— 这个目录是一个自包含部署包

**包根 = 本文件所在目录。** 无论这个包被解压到哪里（中文目录、带空格的目录、U 盘、别的盘符都一样），
下面三条都成立：

1. 要部署，读并严格照做：`skill/iqoo-neo5s-temproot/SKILL.md`
   - 它是包内 skill，**不要复制到 `~/.dsh/skills/`**：`deploy/` 与 `assets/` 都是相对本包根定位的。
   - 如果用户是把 SKILL.md 的路径贴给你的，SKILL.md 的 §0.0 会教你怎么从路径反推包根。
2. 人类操作者可以双击 `activate.cmd`（Windows）或 `bash activate.sh`（Linux/macOS）。
3. 想直接跑脚本、不经过 Agent：`bash deploy/run-all.sh`（在包根下执行）。

硬约束（本包所有脚本都已内置）：
- 不刷写任何分区；只利用内存漏洞 + `init_module` + `/data` 下的文件。
- 一次开机只打一枪；`run-all.sh` 检测到本 boot 已打靶会自动重启重来。
- 内核必须正好是 `5.4.281-qgki-g00caa393cdd5`，否则脚本直接拒绝。

成功判据（脚本最后会打印）：`kernelsu=1`、`zygote64: so=3 libz=3`、`system_server: so=3 libz=3`。
