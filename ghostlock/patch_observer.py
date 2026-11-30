import sys
kb='/home/builder/ksunext/kernel/Kbuild'
s=open(kb).read()
bad='kernelsu-objs += manager/pkg_observer.o'
if bad in s:
    s=s.replace(bad+'\n','',1)
    open(kb,'w').write(s)
    print('Kbuild: removed pkg_observer.o')
else:
    print('Kbuild: pkg_observer line not found (maybe already removed)')

h='/home/builder/ksunext/kernel/manager/manager_observer.h'
t=open(h).read()
if '#include <linux/version.h>' not in t:
    t=t.replace('#define __KSU_H_MANAGER_OBSERVER','#define __KSU_H_MANAGER_OBSERVER\n\n#include <linux/version.h>',1)
anchor='#else\nint ksu_observer_init(void);'
new='''#elif LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)
/* 5.4 port: pkg_observer needs fsnotify handle_inode_event (5.9+) and TWA_RESUME. */
static inline int ksu_observer_init(void)
{
    return 0;
}
static inline void ksu_observer_exit(void)
{
}
#else
int ksu_observer_init(void);'''
if anchor in t and '5.4 port' not in t:
    t=t.replace(anchor,new,1)
    open(h,'w').write(t)
    print('manager_observer.h: patched')
else:
    print('manager_observer.h: anchor missing or already patched')