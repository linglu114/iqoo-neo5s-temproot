import re, sys
p = "/home/builder/ksunext/kernel/hook/arm64/patch_memory.c"
s = open(p).read()

if "PM_PROBE_V3" in s:
    print("already"); sys.exit(0)

helper = '''
/* PM_PROBE_V3: 落盘探针（stop_machine 的 cb 跑在 stopper 线程上下文，允许睡眠） */
#include "linux/fs.h"
#include "linux/file.h"

static void pm_probe(const char *tag, unsigned long a, unsigned long b, unsigned long c)
{
    struct file *f;
    char buf[160];
    int n;
    loff_t pos = 0;
    mm_segment_t old_fs;

    n = snprintf(buf, sizeof(buf), "%s a=%lx b=%lx c=%lx\\n", tag, a, b, c);
    if (n <= 0)
        return;
    old_fs = get_fs();
    set_fs(KERNEL_DS);
    f = filp_open("/data/local/ksu_probe.txt", O_WRONLY | O_CREAT | O_APPEND, 0666);
    if (!IS_ERR(f)) {
        kernel_write(f, buf, n, &pos);
        vfs_fsync(f, 0);
        filp_close(f, NULL);
    }
    set_fs(old_fs);
}
'''
anchor = '#include "asm-generic/fixmap.h"\n'
idx = s.find(anchor)
if idx < 0:
    print("ANCHOR NOT FOUND"); sys.exit(1)
s = s[:idx+len(anchor)] + helper + s[idx+len(anchor):]

old_head = '''static int ksu_patch_text_nosync(void *dst, void *src, size_t len, int flags)
{
    unsigned long p = (unsigned long)dst;
    int ret;

    int phy_err;
    unsigned long phy = phys_from_virt(p, &phy_err);
    if (phy_err) {
        ret = phy_err;
        goto err;
    }

    void *map = set_fixmap_offset(FIX_TEXT_POKE0, phy);

    ret = (int)copy_to_kernel_nofault(map, src, len);

    clear_fixmap(FIX_TEXT_POKE0);
'''
new_head = '''static int ksu_patch_text_nosync(void *dst, void *src, size_t len, int flags)
{
    unsigned long p = (unsigned long)dst;
    int ret;

    int phy_err;
    unsigned long phy;

    pm_probe("P62 nosync enter", p, len, flags);
    phy = phys_from_virt(p, &phy_err);
    pm_probe("P63 after phys", phy, (unsigned long)phy_err, 0);
    if (phy_err) {
        ret = phy_err;
        goto err;
    }

    void *map = set_fixmap_offset(FIX_TEXT_POKE0, phy);
    pm_probe("P64 after fixmap", (unsigned long)map, phy, 0);

    ret = (int)copy_to_kernel_nofault(map, src, len);
    pm_probe("P65 after copy", (unsigned long)ret, 0, 0);

    clear_fixmap(FIX_TEXT_POKE0);
    pm_probe("P66 after clear", 0, 0, 0);
'''
if old_head not in s:
    print("NOSYNC BODY NOT FOUND"); sys.exit(1)
s = s.replace(old_head, new_head, 1)

pat = re.compile(r"int ksu_patch_text\(void \*dst, void \*src, size_t len, int flags\)\n\{.*?\n\}\n", re.S)
m = pat.search(s)
if not m:
    print("PATCH_TEXT NOT FOUND"); sys.exit(1)

new_fn = '''
int ksu_patch_text(void *dst, void *src, size_t len, int flags)
{
    int ret;
    struct patch_text_info info = {
        .dst = dst,
        .src = src,
        .len = len,
        .cpu_count = ATOMIC_INIT(0),
        .flags = flags,
    };

    pm_probe("P60 patch_text enter", (unsigned long)dst, len, flags);
    ret = stop_machine(ksu_patch_text_cb, &info, cpu_online_mask);
    pm_probe("P67 after stop_machine", (unsigned long)ret, 0, 0);
    if (ret)
        pr_err("failed to patch kernel address 0x%lx: %d\\n", (unsigned long)dst, ret);
    return ret;
}
'''
s = s[:m.start()] + new_fn + s[m.end():]
open(p, "w").write(s)
print("patched PM_PROBE_V3 ok")
