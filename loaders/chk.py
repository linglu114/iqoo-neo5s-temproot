
import struct
import os
p=os.path.join(os.path.dirname(os.path.abspath(__file__)), 'firehoseRM6R.elf')
d=open(p,'rb').read()
print("len",len(d))
print("head16",d[:16].hex(' '))
if d[:4]==b'\x7fELF':
    print("ELF", "class", d[4], "machine", struct.unpack_from('<H',d,18)[0], "entry", hex(struct.unpack_from('<Q',d,24)[0]))
else:
    print("not ELF; ascii:", d[:64])
import re
s = d.decode('latin1')
for kw in ["vivo","iqoo","lahaina","sm8350","firehose","program","patch","RPMB","rpmb"]:
    idxs=[m.start() for m in re.finditer(kw,s,re.I)][:5]
    print(kw, len([1 for _ in re.finditer(kw,s,re.I)]), [hex(i) for i in idxs])
