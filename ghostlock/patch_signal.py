p='/home/builder/ksunext/kernel/supercall/dispatch.c'
s=open(p).read()
if '#include <linux/sched/signal.h>' not in s:
    import re
    m=re.search(r'^#include <linux/[^>]+>', s, re.M)
    if m:
        s = s[:m.start()] + '#include <linux/sched/signal.h>' + chr(10) + s[m.start():]
        open(p,'w').write(s)
        print('added sched/signal.h at top')
    else:
        s = '#include <linux/sched/signal.h>' + chr(10) + s
        open(p,'w').write(s)
        print('prepended')
else:
    print('already there')