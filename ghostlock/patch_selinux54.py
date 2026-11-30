import sys
kb='/home/builder/ksunext/kernel/Kbuild'
s=open(kb).read()
changed=[]
for line in ['kernelsu-objs += selinux/rules.o','kernelsu-objs += feature/selinux_hide.o']:
    if line in s:
        s=s.replace(line+chr(10),'',1)
        changed.append(line)
open(kb,'w').write(s)
print('Kbuild removed:',changed)

h1='/home/builder/ksunext/kernel/selinux/selinux.h'
t=open(h1).read()
if 'void apply_kernelsu_rules();' in t and '5.4 port' not in t:
    t=t.replace('void apply_kernelsu_rules();',
        '/* 5.4 port: SELinux policy injection needs struct selinux_policy (5.5+) */'+chr(10)+
        '#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)'+chr(10)+
        'static inline void apply_kernelsu_rules(void) { }'+chr(10)+
        '#else'+chr(10)+
        'void apply_kernelsu_rules();'+chr(10)+
        '#endif',1)
    open(h1,'w').write(t)
    print('selinux.h patched')

h2='/home/builder/ksunext/kernel/feature/selinux_hide.h'
t2=open(h2).read()
if '5.4 port' not in t2:
    t2=t2.replace('#define __KSU_H_SELINUX_HIDE','#define __KSU_H_SELINUX_HIDE'+chr(10)+chr(10)+'#include <linux/version.h>',1)
    old=t2
    t2=t2.replace('void ksu_selinux_hide_init();',
        '/* 5.4 port: selinux_hide depends on *_with_policy() helpers (5.5+) */'+chr(10)+
        '#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)'+chr(10)+
        'static inline void ksu_selinux_hide_init() { }'+chr(10)+
        'static inline void ksu_selinux_hide_exit() { }'+chr(10)+
        'static inline void ksu_selinux_hide_drop_backup_if_unused() { }'+chr(10)+
        'static inline void ksu_selinux_hide_handle_second_stage() { }'+chr(10)+
        'static inline void ksu_selinux_hide_handle_post_fs_data() { }'+chr(10)+
        '#else'+chr(10)+
        'void ksu_selinux_hide_init();',1)
    t2=t2.replace('void ksu_selinux_hide_handle_post_fs_data();',
        'void ksu_selinux_hide_handle_post_fs_data();'+chr(10)+'#endif',1)
    open(h2,'w').write(t2)
    print('selinux_hide.h patched')
