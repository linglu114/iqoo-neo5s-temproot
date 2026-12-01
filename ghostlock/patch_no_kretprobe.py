import sys
hp = "/home/builder/ksunext/kernel/hook/syscall_hook_manager.c"
h = open(hp).read()
if "KSU_NO_KRETPROBE" in h:
    print("already"); sys.exit(0)
old = """#ifdef CONFIG_KRETPROBES
    syscall_regfunc_rp = init_kretprobe("syscall_regfunc", syscall_regfunc_handler);
    HM1("HM2 after regfunc kretprobe", syscall_regfunc_rp);
    syscall_unregfunc_rp = init_kretprobe("syscall_unregfunc", syscall_unregfunc_handler);
    HM1("HM3 after unregfunc kretprobe", syscall_unregfunc_rp);
#endif
"""
new = """#if defined(CONFIG_KRETPROBES) && !defined(KSU_NO_KRETPROBE)
    syscall_regfunc_rp = init_kretprobe("syscall_regfunc", syscall_regfunc_handler);
    HM1("HM2 after regfunc kretprobe", syscall_regfunc_rp);
    syscall_unregfunc_rp = init_kretprobe("syscall_unregfunc", syscall_unregfunc_handler);
    HM1("HM3 after unregfunc kretprobe", syscall_unregfunc_rp);
#else
    HM("HM2/3 kretprobe disabled");
#endif
"""
if old not in h:
    print("NOT FOUND"); sys.exit(1)
open(hp, "w").write(h.replace(old, new, 1))
print("KSU_NO_KRETPROBE guard added")
