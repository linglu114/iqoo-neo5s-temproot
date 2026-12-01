import re, pathlib
base = pathlib.Path('/home/builder/ksunext/kernel')

# 1) app_profile.c: static void disable_seccomp -> exported
p = base/'policy/app_profile.c'
s = p.read_text()
if 'void ksu_disable_seccomp(void)' not in s:
    s = s.replace('static void disable_seccomp(void)', 'void ksu_disable_seccomp(void)', 1)
    s = s.replace('    disable_seccomp();', '    ksu_disable_seccomp();', 1)
    p.write_text(s)
    print('app_profile.c patched')
else:
    print('app_profile.c already patched')

# 2) app_profile.h: declare
h = base/'policy/app_profile.h'
hs = h.read_text()
if 'ksu_disable_seccomp' not in hs:
    hs = hs.rstrip() + '\nvoid ksu_disable_seccomp(void);\n'
    h.write_text(hs)
    print('app_profile.h patched')
else:
    print('app_profile.h already patched')

# 3) sucompat.c: disable seccomp for ksud exec
sc = base/'feature/sucompat.c'
ss = sc.read_text()
if 'KSU_KSUSD_SECCOMP' not in ss:
    old = '''\tif (unlikely(!filename_user))\n\t\tgoto do_orig_execve;\n'''
    marker = 'do_orig_execve:'
    new = '''\tif (unlikely(!filename_user))\n\t\tgoto do_orig_execve;\n\n\t/* KSU_KSUSD_SECCOMP: the manager execs ksud directly (not via /system/bin/su)\n\t * so the su-compat path never runs; ksud then needs the reboot-magic syscall,\n\t * which an app's seccomp filter blocks. Drop the filter for ksud only. */\n\t{\n\t\tchar kpath[256];\n\t\tunsigned long kaddr = untagged_addr((unsigned long)*filename_user);\n\t\tif (strncpy_from_user(kpath, (const char __user *)kaddr, sizeof(kpath)) > 0 &&\n\t\t    strstr(kpath, \"ksud\")) {\n\t\t\tpr_info(\"exec of %s: disabling seccomp for ksud\\n\", kpath);\n\t\t\tksu_disable_seccomp();\n\t\t}\n\t}\n'''
    if old not in ss:
        print('ERROR: anchor not found')
    else:
        ss = ss.replace(old, new, 1)
        sc.write_text(ss)
        print('sucompat.c patched')
else:
    print('sucompat.c already patched')

# verify
print('--- verify ---')
print(re.findall(r'.*ksu_disable_seccomp.*', (base/'policy/app_profile.c').read_text())[:3])
print([l for l in ss.splitlines() if 'KSU_KSUSD_SECCOMP' in l or 'ksu_disable_seccomp' in l])