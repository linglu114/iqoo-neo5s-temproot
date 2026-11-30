
import io, os, sys

WIN = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock"

# ---------- 1. absmod.c: kmsg via klogctl(3) ----------
p = WIN + "/absmod.c"
src = open(p, encoding="utf-8").read()
start = src.index("static void dump_kmsg_tail(void) {")
end = src.index("\n}\n", start) + 3
new_fn = '''static void dump_kmsg_tail(void) {
    /* SYSLOG_ACTION_READ_ALL (3): slurp the whole ring buffer without clearing.
       /dev/kmsg SEEK_END semantics vary across kernels; klogctl is stable. */
    static char *kb = NULL;
    if (!kb) kb = malloc(4u << 20);
    if (!kb) { printf("(kmsg: oom)\\n"); return; }
    int n = (int)syscall(__NR_syslog, 3, kb, (size_t)(4u << 20));
    if (n <= 0) { printf("(klogctl failed: %s)\\n", strerror(errno)); return; }
    kb[n] = 0;
    int lines = 0;
    char *p = kb + n;
    while (p > kb && lines < 60) { if (*--p == '\\n') lines++; }
    printf("--- kmsg tail ---\\n%s\\n", p);
}
'''
src = src[:start] + new_fn + src[end:]
open(p, "w", encoding="utf-8").write(src)
print("[1] absmod.c kmsg -> klogctl(3) OK")

# ---------- 2. dispatch.c: stub handle_sepolicy ----------
p = "/home/builder/ksunext/kernel/supercall/dispatch.c"
src = open(p, encoding="utf-8").read()
anchor = '#include "preinit/preinit.h"\n'
stub = anchor + '''
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)
/* selinux/rules.c builds on struct selinux_policy (5.5+). Stub it on 5.4. */
static int handle_sepolicy(void __user *user_data, u64 data_len)
{
    (void)user_data;
    (void)data_len;
    return -EINVAL;
}
#endif
'''
assert anchor in src
if "stub it on 5.4" not in src:
    src = src.replace(anchor, stub, 1)
open(p, "w", encoding="utf-8").write(src)
print("[2] dispatch.c handle_sepolicy stub OK")

# ---------- 3. su_mount_ns.c: path_mount -> do_mount ----------
p = "/home/builder/ksunext/kernel/infra/su_mount_ns.c"
src = open(p, encoding="utf-8").read()
old = '''extern int path_mount(const char *dev_name, struct path *path,
                      const char *type_page, unsigned long flags,
                      void *data_page);'''
new = '''#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)
/* 5.4 has no path_mount(); do_mount() takes identical arguments. */
extern long do_mount(const char *dev_name, struct path *path,
                     const char *type_page, unsigned long flags,
                     void *data_page);
#define path_mount do_mount
#else
extern int path_mount(const char *dev_name, struct path *path,
                      const char *type_page, unsigned long flags,
                      void *data_page);
#endif'''
assert old in src, "su_mount_ns old block missing"
if "5.4 has no path_mount" not in src:
    src = src.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(src)
print("[3] su_mount_ns.c path_mount -> do_mount OK")

# ---------- 4. kernel_umount.c: skip path_umount on 5.4 ----------
p = "/home/builder/ksunext/kernel/feature/kernel_umount.c"
src = open(p, encoding="utf-8").read()
old = '''static void ksu_umount_mnt(const char *mnt, struct path *path, int flags)
{
	int err = path_umount(path, flags);
	if (err) {
		pr_info("umount %s failed: %d\\n", mnt, err);
	}
}'''
new = '''static void ksu_umount_mnt(const char *mnt, struct path *path, int flags)
{
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)
	/* 5.4 has no path_umount(); this optional feature is a no-op there. */
	(void)mnt;
	(void)path;
	(void)flags;
#else
	int err = path_umount(path, flags);
	if (err) {
		pr_info("umount %s failed: %d\\n", mnt, err);
	}
#endif
}'''
assert old in src, "kernel_umount old block missing"
if "this optional feature is a no-op" not in src:
    src = src.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(src)
print("[4] kernel_umount.c path_umount no-op OK")

# ---------- 5. app_profile.c: seccomp_filter_release -> put_seccomp_filter ----------
p = "/home/builder/ksunext/kernel/policy/app_profile.c"
src = open(p, encoding="utf-8").read()
old = "void seccomp_filter_release(struct task_struct *tsk);"
new = '''#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)
/* 5.4 exposes put_seccomp_filter() instead of seccomp_filter_release(). */
void put_seccomp_filter(struct task_struct *tsk);
#define seccomp_filter_release put_seccomp_filter
#else
void seccomp_filter_release(struct task_struct *tsk);
#endif'''
assert old in src, "app_profile old decl missing"
if "5.4 exposes put_seccomp_filter" not in src:
    src = src.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(src)
print("[5] app_profile.c seccomp_filter_release -> put_seccomp_filter OK")
print("ALL PATCHES DONE")
