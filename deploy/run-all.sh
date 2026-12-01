#!/usr/bin/env bash
# deploy/run-all.sh —— 从零跑完：探测 → 投放 → 段 A（打靶+KSU）→ 段 B（Vector 注入自检）
#
# 用法：
#   bash deploy/run-all.sh                 # 完整流程
#   SKIP_PROBE=1 bash deploy/run-all.sh    # 跳过探测
#
# 注意：一次开机只能打一枪。重复执行前必须 adb reboot。
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

hr
say "iQOO Neo5S 临时 root + KernelSU + Vector —— 全流程"
say "硬约束：只利用漏洞，不刷写任何分区；临时 root 重启即失效"
hr

if [ "${SKIP_PROBE:-0}" != "1" ]; then
  bash "$DEPLOY_DIR/00-probe.sh" || true
fi

hr
say "步骤 1/3：投放资产"
bash "$DEPLOY_DIR/01-setup.sh" || die "投放失败"
wait_adb 120 || die "adb 掉了"

hr
say "步骤 2/3：段 A（打靶 → KSU → zygiskd → injector → kill zygote）"
bash "$DEPLOY_DIR/02-stage-a.sh" || die "段 A 失败"

hr
say "等 adb 从软重启里恢复"
wait_adb 180 || warn "adb 还没回来，继续试段 B（它自己会重试）"

hr
say "步骤 3/3：段 B（等 injector 落盘 → 判定）"
bash "$DEPLOY_DIR/03-stage-b.sh"
rc=$?

hr
if [ $rc -eq 0 ]; then
  say "🎉 全流程成功：临时 root + KernelSU + Vector 已就绪"
  say "   管理器可见：KernelSU-Next「工作中 · LKM (GKI1) · v3.4.2」；Vector「已激活 2.1 (3073)」"
else
  warn "段 B 判定失败（见上面的判据与处理建议）"
fi
exit $rc
