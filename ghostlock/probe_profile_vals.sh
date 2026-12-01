#!/bin/bash
echo "=== selinux_state 定义 ==="
grep -n -A12 "struct selinux_state {" /home/builder/kernel-54/security/selinux/include/security.h | head -20
echo "=== 符号 ==="
grep -E ' (root_user|init_user_ns|init_groups|selinux_state|init_task|init_cred|empty_zero_page|root_task_group|selinux_blob_sizes|security_hook_heads|nfulnl_logger|loggers|sysctl_bootid)$' /mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock/syms_all.txt
echo "=== mm_struct ==="
pahole -C mm_struct /home/builder/ksunext/kernel/kernelsu.ko 2>/dev/null | head -5
pahole -C mm_struct /home/builder/ksunext/kernel/kernelsu.ko 2>/dev/null | tail -3
