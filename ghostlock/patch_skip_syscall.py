import sys
p = "/home/builder/ksunext/kernel/hook/arm64/syscall_hook.c"
s = open(p).read()
if "KSU_SKIP_SYSCALL_HOOK" in s:
    print("already"); sys.exit(0)
old = """    int ni_slot;

    KSU_P2("P50 enter syscall_hook_init");"""
new = """    int ni_slot;

#ifdef KSU_SKIP_SYSCALL_HOOK
    KSU_P2("P50x syscall_hook SKIPPED (no table patch, no tracepoint)");
    return;
#endif
    KSU_P2("P50 enter syscall_hook_init");"""
if old not in s:
    print("NOT FOUND"); sys.exit(1)
open(p, "w").write(s.replace(old, new, 1))
print("KSU_SKIP_SYSCALL_HOOK guard ok")
