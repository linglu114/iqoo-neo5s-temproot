# -*- coding: utf-8 -*-
# 给 reboot kprobe handler 加无条件 pr_info 探针，判断 kprobe 是否真的触发
p='/home/builder/ksunext/kernel/supercall/supercall.c'
s=open(p,encoding='utf-8',errors='surrogateescape').read()
if 'KSURB probe' in s:
    print('already patched')
else:
    anchor='''    int magic1 = (int)PT_REGS_SYSCALL_PARM1(real_regs);
    int magic2 = (int)PT_REGS_PARM2(real_regs);'''
    assert anchor in s, 'anchor not found'
    add=anchor+'''
#ifdef KSU_PROBE_ENABLED
    {
        static int rb_cnt;
        if (rb_cnt < 40) {
            rb_cnt++;
            pr_info("KSURB probe: magic1=%x magic2=%x pid=%d\\n", magic1, magic2, current->pid);
        }
    }
#endif'''
    s=s.replace(anchor, add, 1)
    open(p,'w',encoding='utf-8').write(s)
    print('patched')
