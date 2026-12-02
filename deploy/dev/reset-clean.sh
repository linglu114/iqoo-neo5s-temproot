#!/usr/bin/env bash
# deploy/dev/reset-clean.sh —— 把手机恢复到「全新」状态，供 App 全流程测试
#   1) 本 boot 已有 KSU 就先重启（一次开机一枪）
#   2) 推资产 → 采样求 slide → 打靶拿 root（post 换成 post-clean.sh，只清理不装模块）
#   3) 读清理回执 → 重启 → 校验 kernelsu=0 / 四个 App 都不在
source "$(dirname "${BASH_SOURCE[0]}")/../lib.sh"

need_device
KSU_N=$(dev_count kernelsu /proc/modules)
say "现状：boot_id=$(ash cat /proc/sys/kernel/random/boot_id | tr -d '\r') kernelsu=$KSU_N"

if [ "${KSU_N:-0}" -gt 0 ]; then
  say "本 boot 已有 KSU —— 重启，之后重新打一枪拿 root 来清 /data/adb"
  a reboot >/dev/null 2>&1 || true
  sleep 10
  wait_adb 180 || die "重启后 adb 没回来"
  say "新 boot_id=$(ash cat /proc/sys/kernel/random/boot_id | tr -d '\r')"
fi

hr
say "[0/4] 推资产"
bash "$DEPLOY_DIR/01-setup.sh" || die "01-setup 失败"
a push "$(winpath "$DEPLOY_DIR/dev/post-clean.sh")" "$DEV_TMP/post-clean.sh" >/dev/null || die "push post-clean 失败"
ash "chmod 755 $DEV_TMP/post-clean.sh"

hr
say "[1/4] perfips 采样"
ash "rm -f $DEV_TMP/ips.txt; timeout 180 $DEV_TMP/perfips 15 173 > $DEV_TMP/ips.txt 2>/dev/null"
lines=$(ash "wc -l < $DEV_TMP/ips.txt" | tr -d '\r')
say "采样行数=${lines:-0}"
[ "${lines:-0}" -gt 1000 ] || die "采样太少"
mkdir -p "$WORK_DIR"
a pull "$DEV_TMP/ips.txt" "$(winpath "$WORK_DIR/ips.txt")" >/dev/null || die "pull 失败"
awk 'NR%8==0' "$WORK_DIR/ips.txt" | head -15000 > "$WORK_DIR/sample.txt"
PY=""
for c in python python3 py; do command -v "$c" >/dev/null 2>&1 && { PY="$c"; break; }; done
[ -n "$PY" ] || die "找不到 python"
slide_out=$(PYTHONIOENCODING=utf-8 "$PY" "$(winpath "$DEPLOY_DIR/slide.py")" "$(winpath "$WORK_DIR/sample.txt")" --ctrl "$(winpath "$ASSET_DIR/ctrl.txt")") || die "slide 失败（NOSLIDE 就是证据不足，重启重来）"
printf '%s\n' "$slide_out" | sed 's/^/  /'
SLIDE=$(printf '%s\n' "$slide_out" | awk '/^SLIDE /{print $2}')
[ -n "$SLIDE" ] || die "没拿到 SLIDE"

hr
say "[2/4] 打靶（post = post-clean.sh，只清理、不装模块）"
ash "rm -f $DEV_TMP/clean_after.txt; cp -f $DEV_TMP/pr.log $DEV_TMP/pr.log.prev 2>/dev/null; true"
PRCMD="nohup setsid $DEV_TMP/pr $SLIDE hammer hijack shape2 sen victim shell ph2=0 ncopy5 shots=25 maxr=8 nph=7 rounds=200 wcpu=6 mcpu=0 kids post=$DEV_TMP/post-clean.sh > $DEV_TMP/pr.log 2>&1 < /dev/null &"
ash "$PRCMD"

say "[3/4] 等清理回执（最多 300s）"
waited=0; ok=0
while [ "$waited" -lt 300 ]; do
  sleep 5; waited=$((waited+5))
  got=$(ash "grep -c CLEAN_DONE $DEV_TMP/clean_after.txt 2>/dev/null" | tr -d '\r')
  if [ "${got:-0}" -ge 1 ]; then ok=1; break; fi
  if [ "$waited" -gt 20 ] && [ -z "$(ash 'pidof pr' | tr -d '\r')" ]; then
    say "pr 已退出但没有 CLEAN_DONE ⇒ 这枪没拿到 root"
    ash "grep -E 'CapEff|KID>out|SLA|收工|DONE' $DEV_TMP/pr.log 2>/dev/null | tail -8" | tr -d '\r' | sed 's/^/  /'
    die "打靶失败 —— adb reboot 后重跑本脚本"
  fi
done
[ "$ok" = "1" ] || die "超时没等到 CLEAN_DONE"

hr
say "清理回执"
ash "cat $DEV_TMP/clean_after.txt 2>/dev/null" | tr -d '\r' | sed 's/^/  /'

hr
say "[4/4] 重启到干净状态"
a reboot >/dev/null 2>&1 || true
sleep 10
wait_adb 180 || die "重启后 adb 没回来"
echo "boot_id=$(ash cat /proc/sys/kernel/random/boot_id | tr -d '\r')"
echo "kernelsu=$(dev_count kernelsu /proc/modules)"
echo "selinux=$(ash getenforce | tr -d '\r')"
echo "packages:"
ash "pm list packages | grep -iE 'ne5s|shizuku|ksunext|vector|matrix'" | tr -d '\r' | sed 's/^/  /'
echo "tmp_files=$(ash 'ls /data/local/tmp | wc -l' | tr -d '\r')"
say "完成：设备已是全新状态，可以开始 App 全流程测试（先装 Toolbox）"