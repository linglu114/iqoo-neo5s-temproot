# -*- coding: utf-8 -*-
K='/home/builder/ksunext/kernel'
fixes = [
  (K+'/hook/arm64/syscall_hook.c', [
    ('pr_err("direct: no sys_call_table\n");', 'pr_err("direct: no sys_call_table\\n");'),
    ('pr_err("direct: patch nr=%d failed\n", ksu_direct_nrs[i]);', 'pr_err("direct: patch nr=%d failed\\n", ksu_direct_nrs[i]);'),
    ('pr_info("direct: hooked nr=%d orig=%px\n", ksu_direct_nrs[i], ksu_direct_orig[i]);', 'pr_info("direct: hooked nr=%d orig=%px\\n", ksu_direct_nrs[i], ksu_direct_orig[i]);'),
  ]),
  (K+'/supercall/supercall.c', [
    ('pr_warn("direct reboot: install fd add task_work failed\n");', 'pr_warn("direct reboot: install fd add task_work failed\\n");'),
  ]),
]
for p, pairs in fixes:
    s=open(p,encoding='utf-8',errors='surrogateescape').read()
    for bad, good in pairs:
        if bad in s:
            s=s.replace(bad, good)
            print('fixed', p, bad[:40])
        else:
            print('NOT FOUND', p, bad[:40])
    open(p,'w',encoding='utf-8').write(s)
