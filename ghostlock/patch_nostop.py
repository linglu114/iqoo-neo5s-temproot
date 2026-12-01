import re, sys
p = "/home/builder/ksunext/kernel/hook/arm64/patch_memory.c"
s = open(p).read()
if "KSU_NO_STOP_MACHINE" in s:
    print("already"); sys.exit(0)

pat = re.compile(r"int ksu_patch_text\(void \*dst, void \*src, size_t len, int flags\)\n\{.*?\n\}\n", re.S)
m = pat.search(s)
if not m:
    print("NOT FOUND"); sys.exit(1)

new_fn = '''
/* KSU_NO_STOP_MACHINE: sys_call_table 表项 8 字节对齐，AArch64 对齐 64-bit store 原子，
 * 不需要 stop_machine（本机 stop_machine 在 init_module 上下文死锁）。 */
int ksu_patch_text(void *dst, void *src, size_t len, int flags)
{
    int ret;
    pm_probe("P60 patch_text enter", (unsigned long)dst, len, flags);
    ret = ksu_patch_text_nosync(dst, src, len, flags);
    pm_probe("P67 after nosync", (unsigned long)ret, 0, 0);
    return ret;
}
'''
s = s[:m.start()] + new_fn + s[m.end():]
open(p, "w").write(s)
print("patched KSU_NO_STOP_MACHINE ok")
