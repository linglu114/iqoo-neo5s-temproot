#!/bin/bash
KO=/home/builder/ksunext/kernel/kernelsu.ko
ls -l "$KO" 2>&1
echo "=== task_struct ==="
pahole -C task_struct "$KO" 2>&1 | grep -E "\b(prio|normal_prio|sched_task_group|pi_lock|pi_waiters|pi_top_task|pi_blocked_on|atomic_flags|real_cred|cred|comm|tasks|seccomp|pid|tgid)\b" | head -40
echo "=== cred ==="
pahole -C cred "$KO" 2>&1 | head -40
