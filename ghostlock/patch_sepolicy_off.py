kb='/home/builder/ksunext/kernel/Kbuild'
s=open(kb).read()
line='kernelsu-objs += selinux/sepolicy.o'
if line in s:
    s=s.replace(line+chr(10),'',1)
    open(kb,'w').write(s)
    print('removed sepolicy.o')
else:
    print('not found')