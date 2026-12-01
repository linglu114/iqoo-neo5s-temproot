import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
hdr = '.method public final d()V'
i = s.index(hdr)
j = s.index('.end method', i) + len('.end method')
new = '''.method public final d()V
    .locals 0

    .line 1
    return-void
.end method'''
s2 = s[:i] + new + s[j:]
open(p, 'w', encoding='utf-8', newline='\n').write(s2)
print('patched, old len', j-i, 'new len', len(new))
