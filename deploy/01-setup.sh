#!/usr/bin/env bash
# deploy/01-setup.sh —— 把打靶资产投放到设备 /data/local/tmp，并校验大小。
# 幂等：重复执行会覆盖，已存在且大小一致时跳过。
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

check_assets || exit 1
need_device

hr
say "资产目录：$ASSET_DIR"
say "目标：$DEV_TMP"

pushed=0
skipped=0
localonly=0
for n in $(asset_names); do
  if is_local_asset "$n"; then
    printf '  - %-20s (仅本地，供 05-managers 安装，不推送)
' "$n"
    localonly=$((localonly+1))
    continue
  fi
  local_sz=$(wc -c < "$ASSET_DIR/$n" | tr -d ' ')
  dev_sz=$(ash "stat -c %s $DEV_TMP/$n 2>/dev/null" | tr -d '\r')
  if [ "${dev_sz:-}" = "$local_sz" ]; then
    printf '  = %-20s %8s B (已存在)\n' "$n" "$local_sz"
    skipped=$((skipped+1))
    continue
  fi
  say "  推送 $n（$local_sz B）"
  a push "$(winpath "$ASSET_DIR/$n")" "$DEV_TMP/$n" >/dev/null || die "push $n 失败"
  pushed=$((pushed+1))
done

# 可执行的文件（toybox chmod 存在；不要用 ls -l 判断）
ash "chmod 755 $DEV_TMP/perfips $DEV_TMP/pr $DEV_TMP/absmod $DEV_TMP/ksud" || die "chmod 失败"
ash "chmod 644 $DEV_TMP/post.sh $DEV_TMP/injector.sh $DEV_TMP/vector_daemon_nomount.sh $DEV_TMP/chk3.sh $DEV_TMP/ctrl.txt $DEV_TMP/meta-overlayfs.zip $DEV_TMP/zygisknext.zip $DEV_TMP/v21.zip" || true

hr
say "校验（设备端大小 / 权限）"
for n in $(asset_names); do
  is_local_asset "$n" && continue
  sz=$(ash "stat -c %s $DEV_TMP/$n 2>/dev/null" | tr -d '\r')
  local_sz=$(wc -c < "$ASSET_DIR/$n" | tr -d ' ')
  if [ "${sz:-}" = "$local_sz" ]; then st=OK; else st=BAD; fi
  printf '  %s %-20s %8s B\n' "$st" "$n" "${sz:-0}"
done
ash "ls -l $DEV_TMP/perfips $DEV_TMP/pr $DEV_TMP/absmod" | tr -d '\r' | sed 's/^/  /'

hr
say "完成：推送 $pushed 个，跳过 $skipped 个，仅本地 $localonly 个"
say "下一步：bash deploy/02-stage-a.sh"
