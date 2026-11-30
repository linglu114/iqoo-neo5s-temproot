
import struct
elf_path = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock/ota/neo5s.elf"
data = open(elf_path, "rb").read()
e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
e_shentsize = struct.unpack_from("<H", data, 0x3A)[0]
e_shnum = struct.unpack_from("<H", data, 0x3C)[0]
segs = []
for i in range(e_shnum):
    off = e_shoff + i*e_shentsize
    name, typ, flags, addr, offset, size = struct.unpack_from("<IIQQQQ", data, off)
    if typ != 8 and size:
        segs.append((addr, offset, size))
def v2o(v):
    for addr, off, size in segs:
        if addr <= v < addr + size:
            return off + (v - addr)
    return None
# hypothesis: __ksymtab real start = 0xffffffc0122e9920, struct 24 bytes, kcrctab 4 bytes
ksym_start = 0xffffffc0122e9920
mod_entry = 0xffffffc012302fb0
i = (mod_entry - ksym_start)//24
print("index =", i, "remainder =", (mod_entry - ksym_start) % 24)
kc = 0xffffffc012338ed8 + i*4
print("kcrctab entry addr =", hex(kc))
o = v2o(kc)
print("file off =", hex(o) if o else None)
if o:
    raw = data[o:o+4]
    print("raw bytes:", raw.hex())
    print("crc = 0x%08x" % struct.unpack("<I", raw)[0])
# also dump 8 entries around
if o:
    for k in range(-4, 5):
        oo = v2o(kc + k*4)
        print("  [%d] crc=0x%08x" % (i+k, struct.unpack_from("<I", data, oo)[0]))
