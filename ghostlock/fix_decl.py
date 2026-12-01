# -*- coding: utf-8 -*-
p='/home/builder/ksunext/kernel/supercall/supercall.c'
s=open(p,encoding='utf-8',errors='surrogateescape').read()
if 'extern long ksu_direct_call_orig' in s:
    print('already')
else:
    anchor='long ksu_supercall_reboot(const struct pt_regs *regs)'
    assert anchor in s
    s=s.replace(anchor, 'extern long ksu_direct_call_orig(int nr, const struct pt_regs *regs);\n\n'+anchor, 1)
    open(p,'w',encoding='utf-8').write(s)
    print('decl added')
