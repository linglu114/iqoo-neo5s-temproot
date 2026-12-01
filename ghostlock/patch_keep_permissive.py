p='/home/builder/ksunext/kernel/core/init.c'
lines=open(p,encoding='utf-8',errors='surrogateescape').read().split('\n')
# lines[247] is line 248
assert 'getenforce' in lines[247], lines[247]
# block: 248 if, 249 KSU_P, 250 pr_info, 251 setenforce, 252 }
blk=lines[247:252]
print('BLOCK:', blk)
new=['#ifdef KSU_KEEP_PERMISSIVE']+['\t\t/* setenforce skipped for debugging */']+['#else']+blk+['#endif']
lines[247:252]=new
open(p,'w',encoding='utf-8').write('\n'.join(lines))
print('patched')
