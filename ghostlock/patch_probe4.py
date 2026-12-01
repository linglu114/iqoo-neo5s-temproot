import io

# 1) init.c: 把探针 helper 从 static 改为全局（供 syscall_hook.c 调用）
p = "/home/builder/ksunext/kernel/core/init.c"
s = io.open(p, encoding="utf-8").read()
old = "static void ksu_probe(const char *tag)"
if old in s:
    s = s.replace(old, "void ksu_probe(const char *tag)", 1)
    io.open(p, "w", encoding="utf-8").write(s)
    print("init.c: ksu_probe -> global")
elif "void ksu_probe(const char *tag)" in s:
    print("init.c: already global")
else:
    raise SystemExit("init.c: helper not found")

# 2) arm64/syscall_hook.c: 插入 KSU_P2 宏与细粒度探针
q = "/home/builder/ksunext/kernel/hook/arm64/syscall_hook.c"
t = io.open(q, encoding="utf-8").read()

if "KSU_P2" not in t:
    anchor = '#include "klog.h" // IWYU pragma: keep'
    assert anchor in t, "klog anchor missing"
    block = anchor + """

#ifdef KSU_PROBE_ENABLED
extern void ksu_probe(const char *tag);
#define KSU_P2(x) ksu_probe(x)
#else
#define KSU_P2(x) do { } while (0)
#endif
"""
    t = t.replace(anchor, block, 1)

def after(old, text):
    global t
    assert old in t, "missing: " + old[:70]
    t = t.replace(old, old + text, 1)

def before(old, text):
    global t
    assert old in t, "missing: " + old[:70]
    t = t.replace(old, text + old, 1)

if "P50 enter" not in t:
    after("void __init ksu_syscall_hook_init(void)\n{\n    int ni_slot;\n",
          '\n    KSU_P2("P50 enter syscall_hook_init");')

if "P51 after memset" not in t:
    after("    memset(syscall_hooks, 0, sizeof(syscall_hooks));\n",
          '    KSU_P2("P51 after memset");\n')

if "P52 after resolve table" not in t:
    after('    ksu_syscall_table = (syscall_fn_t *)ksu_resolve_symbol_for_functable_hook("sys_call_table");\n',
          '    KSU_P2("P52 after resolve sys_call_table");\n')

if "P53 table non-null" not in t:
    after("    if (!ksu_syscall_table)\n        return;\n",
          '    KSU_P2("P53 table non-null");\n')

if "P54a enter find_ni" not in t:
    after('    ni_syscall = (unsigned long)ksu_resolve_symbol_for_functable_hook("__arm64_sys_ni_syscall");\n',
          '    KSU_P2("P54a after resolve ni_syscall");\n')

if "P54 before find_ni" not in t:
    before("    if (ksu_find_ni_syscall_slots(&ni_slot, 1) < 1) {",
           '    KSU_P2("P54 before find_ni_syscall_slots");\n')

if "P55 after find_ni" not in t:
    after("    ksu_dispatcher_nr = ni_slot;\n",
          '    KSU_P2("P55 after find_ni_syscall_slots");\n')

if "P56 table hook done" not in t:
    after('    pr_info("dispatcher installed at slot %d\\n", ksu_dispatcher_nr);\n',
          '    KSU_P2("P56 dispatcher installed");\n')

io.open(q, "w", encoding="utf-8").write(t)
print("syscall_hook.c: probes inserted")
print("total KSU_P2 lines:", t.count("KSU_P2("))
