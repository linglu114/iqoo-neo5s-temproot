import sys
p='/home/builder/ksunext/kernel/infra/seccomp_cache.c'
s=open(p).read()
if '__KSU_SECCOMP_54_GUARD' in s:
    print('already patched'); sys.exit(0)
marker='#include "infra/seccomp_cache.h"'
assert marker in s, 'marker missing'
guard = marker + """

// __KSU_SECCOMP_54_GUARD: seccomp cache (struct action_cache / SECCOMP_ARCH_*_NR)
// only exists since Linux 5.10. On older kernels provide no-op stubs.
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)
void ksu_seccomp_clear_cache(struct seccomp_filter *filter, int nr)
{
    (void)filter;
    (void)nr;
}
void ksu_seccomp_allow_cache(struct seccomp_filter *filter, int nr)
{
    (void)filter;
    (void)nr;
}
#else
"""
s = s.replace(marker, guard, 1)
s = s.rstrip() + chr(10) + chr(10) + '#endif // LINUX_VERSION_CODE >= 5.10' + chr(10)
open(p,'w').write(s)
print('patched seccomp_cache.c')