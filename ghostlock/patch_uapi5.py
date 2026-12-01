import io,sys,re
p='/home/builder/ksunext/uapi/supercall.h'
s=io.open(p,encoding='utf-8').read()
old='static const __u32 KERNEL_SU_UAPI_VERSION = 6;'
new='static const __u32 KERNEL_SU_UAPI_VERSION = 5;'
assert old in s, 'pattern not found'
io.open(p,'w',encoding='utf-8',newline='').write(s.replace(old,new,1))
print('patched uapi -> 5')
