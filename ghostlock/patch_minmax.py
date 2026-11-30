p='/home/builder/ksunext/kernel/sulog/event.c'
s=open(p).read()
old='#include <linux/minmax.h>'
new='''#include <linux/version.h>
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
#include <linux/minmax.h>
#else
#include <linux/kernel.h>
#endif'''
if 'LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)' in s and 'minmax' in s and '5.10' in s:
    print('already patched')
elif old in s:
    s=s.replace(old,new,1)
    open(p,'w').write(s)
    print('patched event.c')
else:
    print('line not found')