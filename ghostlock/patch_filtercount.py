import sys
p='/home/builder/ksunext/kernel/policy/app_profile.c'
s=open(p).read()
bad='    atomic_set(&current->seccomp.filter_count, 0);'
if 'LINUX_VERSION_CODE >= KERNEL_VERSION(5, 9, 0)\n    atomic_set(&current->seccomp.filter_count' in s:
    print('already patched'); sys.exit(0)
if bad not in s:
    print('line not found'); sys.exit(1)
good='''#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 9, 0)
    atomic_set(&current->seccomp.filter_count, 0);
#endif'''
s=s.replace(bad,good,1)
open(p,'w').write(s)
print('patched app_profile.c filter_count')