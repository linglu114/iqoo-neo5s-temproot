import sys
P="/home/builder/ksunext/kernel/hook/arm64/syscall_hook.c"
s=open(P,encoding="utf-8").read()
def rep(a,b,cnt=1):
    global s
    n=s.count(a)
    if n!=cnt:
        print("MISMATCH",repr(a[:50]),n); sys.exit(1)
    s=s.replace(a,b)
rep("static syscall_fn_t ksu_direct_orig[1];","static syscall_fn_t ksu_direct_orig[6];")
rep("static const int ksu_direct_nrs[1] = {\n    __NR_reboot\n};","static const int ksu_direct_nrs[6] = {\n    __NR_setresuid, __NR_execve, __NR_execveat, __NR_newfstatat,\n    __NR_faccessat, __NR_reboot\n};")
rep("for (i = 0; i < 1; i++)","for (i = 0; i < 6; i++)",3)
rep("static syscall_fn_t ksu_direct_wrappers[1] = {\n    (syscall_fn_t)ksu_w_reboot,\n};","static syscall_fn_t ksu_direct_wrappers[6] = {\n    (syscall_fn_t)ksu_w_setresuid, (syscall_fn_t)ksu_w_execve,\n    (syscall_fn_t)ksu_w_execveat, (syscall_fn_t)ksu_w_newfstatat,\n    (syscall_fn_t)ksu_w_faccessat, (syscall_fn_t)ksu_w_reboot\n};")
open(P,"w",encoding="utf-8").write(s)
print("OK")