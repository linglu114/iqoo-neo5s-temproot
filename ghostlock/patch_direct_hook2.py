# -*- coding: utf-8 -*-
# 升级 direct hook：加 __NR_reboot（supercall），共 6 项
import re
K='/home/builder/ksunext/kernel'

NEW = r'''/* ================= direct syscall table hook (5.4) ================= */
#ifndef KSU_DIRECT_TABLE_HOOK_IMPL
#define KSU_DIRECT_TABLE_HOOK_IMPL
#include "../syscall_event_bridge.h"
extern long ksu_supercall_reboot(const struct pt_regs *regs);

static syscall_fn_t ksu_direct_orig[6];
static bool ksu_direct_active;
static const int ksu_direct_nrs[6] = {
    __NR_setresuid, __NR_execve, __NR_execveat, __NR_newfstatat, __NR_faccessat, __NR_reboot
};

long ksu_direct_call_orig(int nr, const struct pt_regs *regs)
{
    syscall_fn_t fn = NULL;
    int i;
    if (ksu_direct_active) {
        for (i = 0; i < 6; i++)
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
static long ksu_w_reboot(const struct pt_regs *r)    { return ksu_supercall_reboot(r); }

static syscall_fn_t ksu_direct_wrappers[6] = {
    (syscall_fn_t)ksu_w_setresuid, (syscall_fn_t)ksu_w_execve,
    (syscall_fn_t)ksu_w_execveat, (syscall_fn_t)ksu_w_newfstatat,
    (syscall_fn_t)ksu_w_faccessat, (syscall_fn_t)ksu_w_reboot,
};

void __init ksu_direct_hooks_init(void)
{
    int i;
    if (!ksu_syscall_table) {
        pr_err("direct: no sys_call_table\n");
        return;
    }
    for (i = 0; i < 6; i++)
        ksu_direct_orig[i] = READ_ONCE(ksu_syscall_table[ksu_direct_nrs[i]]);
    ksu_direct_active = true;
    for (i = 0; i < 6; i++) {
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

p=K+'/hook/arm64/syscall_hook.c'
s=open(p,encoding='utf-8',errors='surrogateescape').read()
s2=re.sub(r'/\* =+ direct syscall table hook \(5\.4\) =+ \*/.*?\n#endif\n', NEW, s, flags=re.S)
if s2==s:
    print('syscall_hook.c: no match (check marker)')
else:
    open(p,'w',encoding='utf-8').write(s2)
    print('syscall_hook.c updated to 6 hooks')

# supercall.c: 加 ksu_supercall_reboot
p=K+'/supercall/supercall.c'
s=open(p,encoding='utf-8',errors='surrogateescape').read()
if 'ksu_supercall_reboot' in s:
    print('supercall.c already patched')
else:
    anchor='static struct kprobe reboot_kp = {'
    assert anchor in s
    fn='''long ksu_supercall_reboot(const struct pt_regs *regs)
{
    int magic1 = (int)PT_REGS_PARM1(regs);
    int magic2 = (int)PT_REGS_PARM2(regs);
    unsigned long arg4 = (unsigned long)PT_REGS_SYSCALL_PARM4(regs);

    if (magic1 == KSU_INSTALL_MAGIC1 && magic2 == KSU_INSTALL_MAGIC2) {
        struct ksu_install_fd_tw *tw = kzalloc(sizeof(*tw), GFP_ATOMIC);
        if (tw) {
            tw->outp = (int __user *)arg4;
            tw->cb.func = ksu_install_fd_tw_func;
            if (task_work_add(current, &tw->cb, TWA_RESUME)) {
                kfree(tw);
                pr_warn("direct reboot: install fd add task_work failed\\n");
            }
        }
    }
    return ksu_direct_call_orig(__NR_reboot, regs);
}

'''
    s=s.replace(anchor, fn+anchor, 1)
    open(p,'w',encoding='utf-8').write(s)
    print('supercall.c patched')
