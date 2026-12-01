# -*- coding: utf-8 -*-
p='/home/builder/ksunext/kernel/hook/arm64/syscall_hook.c'
s=open(p,encoding='utf-8',errors='surrogateescape').read()

old_logic = """    if (ksu_direct_active) {
        for (i = 0; i < 6; i++)
            if (ksu_direct_nrs[i] == nr) { fn = ksu_direct_orig[i]; break; }
    } else if (ksu_syscall_table) {
        fn = READ_ONCE(ksu_syscall_table[nr]);
    }"""
new_logic = """    if (ksu_direct_active) {
        for (i = 0; i < 6; i++)
            if (ksu_direct_nrs[i] == nr) { fn = ksu_direct_orig[i]; break; }
    }
    if (!fn && ksu_syscall_table) {
        fn = READ_ONCE(ksu_syscall_table[nr]);
    }"""

pairs = [
 (old_logic, new_logic),
 ("static syscall_fn_t ksu_direct_orig[6];", "static syscall_fn_t ksu_direct_orig[1];"),
 ("static const int ksu_direct_nrs[6] = {\n    __NR_setresuid, __NR_execve, __NR_execveat, __NR_newfstatat, __NR_faccessat, __NR_reboot\n};",
  "static const int ksu_direct_nrs[1] = {\n    __NR_reboot\n};"),
 ("static syscall_fn_t ksu_direct_wrappers[6] = {\n    (syscall_fn_t)ksu_w_setresuid, (syscall_fn_t)ksu_w_execve,\n    (syscall_fn_t)ksu_w_execveat, (syscall_fn_t)ksu_w_newfstatat,\n    (syscall_fn_t)ksu_w_faccessat, (syscall_fn_t)ksu_w_reboot,\n};",
  "static syscall_fn_t ksu_direct_wrappers[1] = {\n    (syscall_fn_t)ksu_w_reboot,\n};"),
 ("for (i = 0; i < 6; i++)", "for (i = 0; i < 1; i++)"),
]
for a,b in pairs:
    if a not in s:
        print('MISS', a[:60].replace(chr(10),'|'))
    else:
        s = s.replace(a, b)
open(p,'w',encoding='utf-8').write(s)
print('reboot-only patched')
