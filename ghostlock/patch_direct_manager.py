# -*- coding: utf-8 -*-
p='/home/builder/ksunext/kernel/hook/syscall_hook_manager.c'
s=open(p,encoding='utf-8',errors='surrogateescape').read()
if 'KSU_DIRECT_TABLE_HOOK' in s:
    print('already direct-patched')
else:
    NL=chr(10)
    start='    // Register syscall hooks via dispatcher'+NL
    end='    HM("HM5b before setuid_hook_init");'
    i=s.index(start); j=s.index(end, i)
    block=s[i:j]
    new=('#ifdef KSU_DIRECT_TABLE_HOOK'+NL+
         '    { extern void ksu_direct_hooks_init(void); ksu_direct_hooks_init(); }'+NL+
         '    HM("HM4b direct hooks installed");'+NL+
         '#else'+NL+
         block+
         '#endif /* KSU_DIRECT_TABLE_HOOK */'+NL)
    s=s[:i]+new+s[j:]
    open(p,'w',encoding='utf-8').write(s)
    print('patched', len(new))
