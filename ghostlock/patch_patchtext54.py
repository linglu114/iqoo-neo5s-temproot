import re, sys
p = "/home/builder/ksunext/kernel/hook/arm64/patch_memory.c"
s = open(p).read()

if "KSU_PATCH_TEXT_USE_INSNS" in s:
    print("already patched")
    sys.exit(0)

new_fn = '''
/* 5.4 port: use the kernel's own aarch64_insn_patch_text (image rodata path
 * uses phys_to_page(__pa_symbol()) + fixmap, verified against 5.4.302 insn.c).
 * KSU_PATCH_TEXT_USE_INSNS */
extern int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);

int ksu_patch_text(void *dst, void *src, size_t len, int flags)
{
    void *addrs[8];
    u32 insns[8];
    int cnt = 0;
    size_t i;

    (void)flags;
    if (!dst || !src)
        return -EINVAL;
    if (len == 0 || len % 4 || len > sizeof(insns))
        return -EINVAL;

    for (i = 0; i < len; i += 4) {
        memcpy(&insns[cnt], (const char *)src + i, 4);
        addrs[cnt] = (char *)dst + i;
        cnt++;
    }

    return aarch64_insn_patch_text(addrs, insns, cnt);
}
'''

# replace the old ksu_patch_text function body
pat = re.compile(r"int ksu_patch_text\(void \*dst, void \*src, size_t len, int flags\)\n\{.*?\n\}\n", re.S)
m = pat.search(s)
if not m:
    print("PATTERN NOT FOUND"); sys.exit(1)
s = s[:m.start()] + new_fn + s[m.end():]
open(p, "w").write(s)
print("patched ok, old len", m.end()-m.start())
