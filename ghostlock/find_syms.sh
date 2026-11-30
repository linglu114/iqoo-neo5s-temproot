#!/bin/bash
cd ~/ksunext/kernel || exit 1
for s in tasklist_lock init_mm uts_sem avc_has_perm selinux_state kallsyms_lookup_name task_work_add path_mount __arm64_sys_close __tracepoint_sys_enter mntns_operations; do
  echo "== $s =="
  grep -rn "\b$s\b" --include=*.c --include=*.h . | grep -v "^./susfs/" | head -4
done
