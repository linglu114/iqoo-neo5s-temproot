import io
p='/home/builder/ksunext/kernel/Kbuild'
s=open(p).read()
bad='ccflags-y += -include /include/kernel_compat_54.h'
good='ccflags-y += -include ' + chr(36) + '(KSU_KERNEL_DIR)/include/kernel_compat_54.h'
if bad in s:
    s = s.replace(bad, good)
    open(p,'w').write(s)
    print('fixed bad line')
elif good in s:
    print('already ok')
else:
    anchor='ccflags-y += -I' + chr(36) + '(KSU_KERNEL_DIR) -I' + chr(36) + '(KSU_KERNEL_DIR)/include'
    if anchor in s:
        s = s.replace(anchor, anchor + '\n' + good, 1)
        open(p,'w').write(s)
        print('inserted')
    else:
        print('ANCHOR NOT FOUND')
