
import struct, os, re
base = r"D:/Data/Work/Project/IQOO-Neo5S/ghostlock"
for f in ["devinfo_now.bin","persist_head.bin","misc.bin"]:
    p = os.path.join(base,f)
    if not os.path.exists(p):
        print(f,'MISSING'); continue
    d = open(p,'rb').read()
    print('==',f,len(d),'==')
    if f=='devinfo_now.bin':
        print('  first16:', d[:16].hex(' '))
        for off,name in [(0x0C,'ver'),(0x0D,'is_unlocked'),(0x0E,'is_unlock_critical'),(0x0F,'struct_ver'),(0x90,'flag90')]:
            print(f'  {name}@0x{off:X} =', struct.unpack_from('<I', d, off)[0] if off+4<=len(d) else 'oob')
        nz=[(i,b) for i,b in enumerate(d) if b]
        print('  nonzero bytes:', len(nz), 'first20:', [(hex(i),hex(b)) for i,b in nz[:20]])
        print('  HMAC@0xCA4 =', d[0xCA4:0xCA8].hex(), ' tail160 zero?', all(b==0 for b in d[0xCA8:0xCA8+160]) if len(d)>0xCA8+160 else 'short')
    else:
        for kw in [b'unlock', b'UNLOCK', b'Unlock', b'bootloader', b'is_unlocked', b'oem']:
            idx=[]; st=0
            while True:
                i=d.find(kw,st)
                if i<0: break
                idx.append(i); st=i+1
                if len(idx)>10: break
            if idx: print(f'  {kw!r}: {len(idx)} hits at', [hex(x) for x in idx[:10]])
            for i in idx[:5]:
                seg = d[max(0,i-32):i+64]
                print('    ', hex(i), repr(seg))
