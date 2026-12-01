import re, sys
K = "/home/builder/ksunext/kernel"
fail = []

# ---------- 1) syscall_hook_manager.c: D0 in handler ----------
p = K + "/hook/syscall_hook_manager.c"
s = open(p).read()
if "D0 redirect" in s:
    print("mgr already")
else:
    old = """    if (ksu_has_syscall_hook(id)) {
        struct pt_regs *current_regs = task_pt_regs(current);"""
    new = """    if (ksu_has_syscall_hook(id)) {
        struct pt_regs *current_regs = task_pt_regs(current);
        HM1("D0 redirect", id);"""
    if old not in s:
        fail.append("mgr anchor")
    else:
        s = s.replace(old, new, 1)
        open(p, "w").write(s)
        print("mgr ok")

# ---------- 2) arm64/syscall_hook.c: dispatcher probes ----------
p = K + "/hook/arm64/syscall_hook.c"
s = open(p).read()
if "D1 disp enter" in s:
    print("disp already")
else:
    m = re.search(r"static long __nocfi ksu_syscall_dispatcher\(const struct pt_regs \*regs\)\n\{.*?\n\}\n", s, re.S)
    if not m:
        fail.append("disp anchor")
    else:
        newfn = '''static long __nocfi ksu_syscall_dispatcher(const struct pt_regs *regs)
{
    KSU_P2("D1 disp enter");
    if (regs->syscallno != ksu_dispatcher_nr)
        return -ENOSYS;

    int orig_nr = (int)PT_REGS_ORIG_SYSCALL(regs);

    KSU_P2("D2 disp pass");
    if (regs->syscallno == orig_nr)
        return -ENOSYS;

    // Restore registers to original state before dispatching
    ((struct pt_regs *)regs)->syscallno = orig_nr;
    PT_REGS_ORIG_SYSCALL((struct pt_regs *)regs) = orig_nr;

    if (likely(orig_nr >= 0 && orig_nr < __NR_syscalls)) {
        ksu_syscall_hook_fn fn = READ_ONCE(syscall_hooks[orig_nr]);
        if (likely(fn)) {
            long dret;
            KSU_P2("D3 before fn");
            dret = fn(orig_nr, regs);
            KSU_P2("D4 after fn");
            return dret;
        }
    }

    return -ENOSYS;
}
'''
        s = s[:m.start()] + newfn + s[m.end():]
        open(p, "w").write(s)
        print("disp ok")

# ---------- 3) syscall_event_bridge.c ----------
p = K + "/hook/syscall_event_bridge.c"
s = open(p).read()
if "D5 execve_common enter" in s:
    print("bridge already")
else:
    anchor = '#include "preinit/preinit.h"\n'
    if anchor not in s:
        fail.append("bridge head")
    else:
        s = s.replace(anchor, anchor + '''
#ifdef KSU_PROBE_ENABLED
extern void ksu_probe(const char *tag);
#define KSU_P2(x) ksu_probe(x)
#else
#define KSU_P2(x) do { } while (0)
#endif
''', 1)

    # D5 entry
    old = "static long __nocfi ksu_hook_execve_common(int orig_nr, const struct pt_regs *regs, bool execveat)\n{\n"
    new = old + '    KSU_P2("D5 execve_common enter");\n'
    if old not in s:
        fail.append("bridge D5")
    else:
        s = s.replace(old, new, 1)

    # D6 after ksud hook block
    old = """    if (static_branch_unlikely(&ksud_execve_key)) {
        if (execveat) {
            ksu_execveat_hook_ksud(regs);
        } else {
            ksu_execve_hook_ksud(regs);
        }
    }
"""
    new = old + '    KSU_P2("D6 after ksud hook");\n'
    if old not in s:
        fail.append("bridge D6")
    else:
        s = s.replace(old, new, 1)

    # D7 after preinit branch
    old = """        ksu_preinit_handle_execve(filename_user, argv_user, orig_nr, (struct pt_regs *)regs, &ret))
        return ret;
"""
    new = old + '    KSU_P2("D7 after preinit");\n'
    if old not in s:
        fail.append("bridge D7")
    else:
        s = s.replace(old, new, 1)

    # D8 after sulog capture
    old = """    if (current_euid().val == 0)
        pending_root_execve = ksu_sulog_capture_root_execve(*filename_user, argv_user, GFP_KERNEL);
"""
    new = old + '    KSU_P2("D8 after sulog_capture");\n'
    if old not in s:
        fail.append("bridge D8")
    else:
        s = s.replace(old, new, 1)

    # D9/D10 around sucompat
    old = """    } else if (ksu_su_compat_enabled) {
        ret = execveat ? ksu_handle_execveat_sucompat(filename_user, orig_nr, (struct pt_regs *)regs) :
                         ksu_handle_execve_sucompat(filename_user, orig_nr, (struct pt_regs *)regs);
        ksu_sulog_emit_pending(pending_root_execve, ret, GFP_KERNEL);
        return ret;
    }
"""
    new = """    } else if (ksu_su_compat_enabled) {
        KSU_P2("D9 before sucompat");
        ret = execveat ? ksu_handle_execveat_sucompat(filename_user, orig_nr, (struct pt_regs *)regs) :
                         ksu_handle_execve_sucompat(filename_user, orig_nr, (struct pt_regs *)regs);
        KSU_P2("D10 after sucompat");
        ksu_sulog_emit_pending(pending_root_execve, ret, GFP_KERNEL);
        return ret;
    }
"""
    if old not in s:
        fail.append("bridge D9")
    else:
        s = s.replace(old, new, 1)

    # D11/D12 around orig call
    old = """    ret = ksu_syscall_table[orig_nr](regs);
    ksu_sulog_emit_pending(pending_root_execve, ret, GFP_KERNEL);
    return ret;
}
"""
    new = """    KSU_P2("D11 before orig syscall");
    ret = ksu_syscall_table[orig_nr](regs);
    KSU_P2("D12 after orig syscall");
    ksu_sulog_emit_pending(pending_root_execve, ret, GFP_KERNEL);
    return ret;
}
"""
    if old not in s:
        fail.append("bridge D11")
    else:
        s = s.replace(old, new, 1)

    # entries of individual hooks
    for fn, tag in [
        ("long __nocfi ksu_hook_newfstatat(int orig_nr, const struct pt_regs *regs)\n{\n", "D16 newfstatat"),
        ("long __nocfi ksu_hook_faccessat(int orig_nr, const struct pt_regs *regs)\n{\n", "D17 faccessat"),
        ("long __nocfi ksu_hook_execve(int orig_nr, const struct pt_regs *regs)\n{\n", "D14 execve"),
        ("long __nocfi ksu_hook_execveat(int orig_nr, const struct pt_regs *regs)\n{\n", "D15 execveat"),
        ("long __nocfi ksu_hook_setresuid(int orig_nr, const struct pt_regs *regs)\n{\n", "D13 setresuid"),
    ]:
        if fn not in s:
            fail.append("entry " + tag)
            continue
        lim = ""
        if tag.startswith("D16") or tag.startswith("D17"):
            cnt = "d16cnt" if tag.startswith("D16") else "d17cnt"
            lim = "    { static int %s; if (%s < 30) { %s++; KSU_P2(\"%s\"); } }\n" % (cnt, cnt, cnt, tag)
        else:
            lim = "    KSU_P2(\"%s\");\n" % tag
        s = s.replace(fn, fn + lim, 1)

    open(p, "w").write(s)
    print("bridge ok")

if fail:
    print("FAIL:", fail)
    sys.exit(1)
print("ALL PATCH OK")
