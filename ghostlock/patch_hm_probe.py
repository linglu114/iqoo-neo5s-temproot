import sys
pm = "/home/builder/ksunext/kernel/hook/arm64/patch_memory.c"
s = open(pm).read()
if "static void pm_probe(" in s:
    s = s.replace("static void pm_probe(", "void pm_probe(", 1)
    open(pm, "w").write(s)
    print("pm_probe -> global")
else:
    print("pm_probe already global or missing:", "void pm_probe(" in s)

hp = "/home/builder/ksunext/kernel/hook/syscall_hook_manager.c"
h = open(hp).read()
if "KSU_HM_PROBE" in h:
    print("already patched"); sys.exit(0)
anchor = '#include "hook/syscall_event_bridge.h"\n'
inject = anchor + """
#ifdef KSU_PROBE_ENABLED
extern void pm_probe(const char *tag, unsigned long a, unsigned long b, unsigned long c);
#define KSU_HM_PROBE
#define HM(x) pm_probe(x, 0, 0, 0)
#define HM1(x, a) pm_probe(x, (unsigned long)(a), 0, 0)
#else
#define HM(x) do { } while (0)
#define HM1(x, a) do { } while (0)
#endif
"""
h = h.replace(anchor, inject, 1)

body_old = """void __init ksu_syscall_hook_manager_init(void)
{
    int ret;
    pr_info("hook_manager: ksu_hook_manager_init called\\n");

#ifdef CONFIG_KRETPROBES
    syscall_regfunc_rp = init_kretprobe("syscall_regfunc", syscall_regfunc_handler);
    syscall_unregfunc_rp = init_kretprobe("syscall_unregfunc", syscall_unregfunc_handler);
#endif
"""
body_new = """void __init ksu_syscall_hook_manager_init(void)
{
    int ret;
    pr_info("hook_manager: ksu_hook_manager_init called\\n");
    HM("HM1 enter");

#ifdef CONFIG_KRETPROBES
    syscall_regfunc_rp = init_kretprobe("syscall_regfunc", syscall_regfunc_handler);
    HM1("HM2 after regfunc kretprobe", syscall_regfunc_rp);
    syscall_unregfunc_rp = init_kretprobe("syscall_unregfunc", syscall_unregfunc_handler);
    HM1("HM3 after unregfunc kretprobe", syscall_unregfunc_rp);
#endif
"""
if body_old not in h:
    print("BODY1 NOT FOUND"); sys.exit(1)
h = h.replace(body_old, body_new, 1)

old2 = """    ksu_register_syscall_hook(__NR_faccessat, ksu_hook_faccessat);

#ifdef CONFIG_HAVE_SYSCALL_TRACEPOINTS
    ret = register_trace_prio_sys_enter"""
new2 = """    ksu_register_syscall_hook(__NR_faccessat, ksu_hook_faccessat);
    HM("HM4 after register 5 hooks");

#ifdef CONFIG_HAVE_SYSCALL_TRACEPOINTS
    ret = register_trace_prio_sys_enter"""
if old2 not in h:
    print("BODY2 NOT FOUND"); sys.exit(1)
h = h.replace(old2, new2, 1)

old3 = """    if (ret) {
        pr_err("hook_manager: failed to register sys_enter tracepoint: %d\\n", ret);
    } else {
        pr_info("hook_manager: sys_enter tracepoint registered\\n");
    }
#endif

    ksu_setuid_hook_init();
    ksu_sucompat_init();
    ksu_avc_spoof_init();
}"""
new3 = """    HM1("HM5 after register_trace_prio_sys_enter", ret);
    if (ret) {
        pr_err("hook_manager: failed to register sys_enter tracepoint: %d\\n", ret);
    } else {
        pr_info("hook_manager: sys_enter tracepoint registered\\n");
    }
#endif
    HM("HM5b before setuid_hook_init");

    ksu_setuid_hook_init();
    HM("HM6 after setuid_hook_init");
    ksu_sucompat_init();
    HM("HM7 after sucompat_init");
    ksu_avc_spoof_init();
    HM("HM8 after avc_spoof_init");
}"""
if old3 not in h:
    print("BODY3 NOT FOUND"); sys.exit(1)
h = h.replace(old3, new3, 1)
open(hp, "w").write(h)
print("patched hook manager probes ok")
