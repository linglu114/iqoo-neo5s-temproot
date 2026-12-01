# -*- coding: utf-8 -*-
# 直接表项 patch：把 sys_call_table[nr] 换成 wrapper，wrapper 调 ksu_hook_*
import sys
K='/home/builder/ksunext/kernel'
def rd(p): return open(p,encoding='utf-8',errors='surrogateescape').read()
def wr(p,s): open(p,'w',encoding='utf-8').write(s)

# ---------- 1) syscall_event_bridge.c / sucompat.c / preinit.c: 调用原函数改为 ksu_direct_call_orig ----------
files = [K+'/hook/syscall_event_bridge.c', K+'/feature/sucompat.c', K+'/preinit/preinit.c']
total = 0
for p in files:
    s = rd(p)
    n1 = s.count('ksu_syscall_table[orig_nr](regs)')
    s = s.replace('ksu_syscall_table[orig_nr](regs)', 'ksu_direct_call_orig(orig_nr, regs)')
    n2 = s.count('ksu_syscall_table[__NR_execveat](regs)')
    s = s.replace('ksu_syscall_table[__NR_execveat](regs)', 'ksu_direct_call_orig(__NR_execveat, regs)')
    # 声明
    if 'long ksu_direct_call_orig(int nr, const struct pt_regs *regs);' not in s:
        if '#include "arch.h"' in s:
            s = s.replace('#include "arch.h"', '#include "arch.h"\nextern long ksu_direct_call_orig(int nr, const struct pt_regs *regs);', 1)
        elif '#include <asm/syscall.h>' in s:
            s = s.replace('#include <asm/syscall.h>', '#include <asm/syscall.h>\nextern long ksu_direct_call_orig(int nr, const struct pt_regs *regs);', 1)
        else:
            s = 'extern long ksu_direct_call_orig(int nr, const struct pt_regs *regs);\n' + s
    wr(p, s)
    print(p, 'replaced', n1, n2)
    total += n1 + n2

# ---------- 2) hook/arm64/syscall_hook.c: 追加 direct 实现 ----------
p = K+'/hook/arm64/syscall_hook.c'
s = rd(p)
if 'KSU_DIRECT_TABLE_HOOK_IMPL' not in s:
    add = r'''
/* ================= direct syscall table hook (5.4) ================= */
#ifndef KSU_DIRECT_TABLE_HOOK_IMPL
#define KSU_DIRECT_TABLE_HOOK_IMPL
#include "../syscall_event_bridge.h"

static syscall_fn_t ksu_direct_orig[5];
static bool ksu_direct_active;
static const int ksu_direct_nrs[5] = {
    __NR_setresuid, __NR_execve, __NR_execveat, __NR_newfstatat, __NR_faccessat
};

long ksu_direct_call_orig(int nr, const struct pt_regs *regs)
{
    syscall_fn_t fn = NULL;
    int i;
    if (ksu_direct_active) {
        for (i = 0; i < 5; i++)
            if (ksu_direct_nrs[i] == nr) { fn = ksu_direct_orig[i]; break; }
    } else if (ksu_syscall_table) {
        fn = READ_ONCE(ksu_syscall_table[nr]);
    }
    if (!fn)
        return -ENOSYS;
    return fn(regs);
}

static long ksu_w_setresuid(const struct pt_regs *r) { return ksu_hook_setresuid(__NR_setresuid, r); }
static long ksu_w_execve(const struct pt_regs *r)    { return ksu_hook_execve(__NR_execve, r); }
static long ksu_w_execveat(const struct pt_regs *r)  { return ksu_hook_execveat(__NR_execveat, r); }
static long ksu_w_newfstatat(const struct pt_regs *r){ return ksu_hook_newfstatat(__NR_newfstatat, r); }
static long ksu_w_faccessat(const struct pt_regs *r) { return ksu_hook_faccessat(__NR_faccessat, r); }

static syscall_fn_t ksu_direct_wrappers[5] = {
    (syscall_fn_t)ksu_w_setresuid, (syscall_fn_t)ksu_w_execve,
    (syscall_fn_t)ksu_w_execveat, (syscall_fn_t)ksu_w_newfstatat,
    (syscall_fn_t)ksu_w_faccessat,
};

void __init ksu_direct_hooks_init(void)
{
    int i;
    if (!ksu_syscall_table) {
        pr_err("direct: no sys_call_table\n");
        return;
    }
    for (i = 0; i < 5; i++)
        ksu_direct_orig[i] = READ_ONCE(ksu_syscall_table[ksu_direct_nrs[i]]);
    ksu_direct_active = true;
    for (i = 0; i < 5; i++) {
        syscall_fn_t f = ksu_direct_wrappers[i];
        if (ksu_patch_text(&ksu_syscall_table[ksu_direct_nrs[i]], &f, sizeof(f),
                           KSU_PATCH_TEXT_FLUSH_DCACHE))
            pr_err("direct: patch nr=%d failed\n", ksu_direct_nrs[i]);
        else
            pr_info("direct: hooked nr=%d orig=%px\n", ksu_direct_nrs[i], ksu_direct_orig[i]);
    }
}
#endif
'''
    marker = '\n#endif\n'
    # append before final #endif (the aarch64 guard)
    idx = s.rstrip().rfind('#endif')
    s = s[:idx] + add + '\n' + s[idx:]
    wr(p, s)
    print(p, 'appended')

# ---------- 3) syscall_hook_manager.c: direct 模式替换 register+tracepoint ----------
p = K+'/hook/syscall_hook_manager.c'
s = rd(p)
if '#ifdef KSU_DIRECT_TABLE_HOOK' not in s:
    old = '''    // Register syscall hooks via dispatcher
    ksu_register_syscall_hook(__NR_setresuid, ksu_hook_setresuid);
    ksu_register_syscall_hook(__NR_execve, ksu_hook_execve);
    ksu_register_syscall_hook(__NR_execveat, ksu_hook_execveat);
    ksu_register_syscall_hook(__NR_newfstatat, ksu_hook_newfstatat);
    ksu_register_syscall_hook(__NR_faccessat, ksu_hook_faccessat);
    HM("HM4 after register 5 hooks");

#ifdef CONFIG_HAVE_SYSCALL_TRACEPOINTS
    ret = register_trace_prio_sys_enter(ksu_sys_enter_handler, NULL, INT_MIN);
#ifndef CONFIG_KRETPROBES
    ksu_mark_running_process_locked();
#endif
    HM1("HM5 after register_trace_prio_sys_enter", ret);
    if (ret) {
        pr_err("hook_manager: failed to register sys_enter tracepoint: %d\n", ret);
    } else {
        pr_info("hook_manager: sys_enter tracepoint registered\n");
    }
#endif
'''
    new = '''#ifdef KSU_DIRECT_TABLE_HOOK
    {
        extern void ksu_direct_hooks_init(void);
        ksu_direct_hooks_init();
        HM("HM4d direct table hooks installed");
    }
#else
''' + old + '''#endif
'''
    assert old in s, 'manager pattern not found'
    s = s.replace(old, new, 1)
    wr(p, s)
    print(p, 'patched')
print('TOTAL replacements', total)
