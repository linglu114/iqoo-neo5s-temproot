import sys
h='/home/builder/ksunext/kernel/include/kernel_compat_54.h'
s=open(h).read()
if 'KSU_TWA_54' not in s:
    add = '''
/* Linux 5.9 introduced enum task_work_notify_mode { TWA_NONE, TWA_RESUME, TWA_SIGNAL };
 * before that task_work_add() took a plain bool notify. */
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 9, 0)
#ifndef KSU_TWA_54
#define KSU_TWA_54 1
#define TWA_RESUME true
#define TWA_SIGNAL true
#endif
#endif
'''
    s = s.rstrip() + chr(10) + add
    open(h,'w').write(s)
    print('compat: TWA_* added')
else:
    print('compat: TWA already there')

p='/home/builder/ksunext/kernel/policy/allowlist.c'
t=open(p).read()
if '#include <linux/sched/task.h>' not in t:
    t=t.replace('#include <linux/task_work.h>','#include <linux/task_work.h>\n#include <linux/sched/task.h>',1)
    open(p,'w').write(t)
    print('allowlist: sched/task.h added')
else:
    print('allowlist: already has sched/task.h')