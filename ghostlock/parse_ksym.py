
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
def read_cstr(v):
    o = v2o(v)
    if o is None: return None
    e = data.find(b"\0", o)
    return data[o:e].decode(errors="replace")

MOD = 0xffffffc012302fb0
o = v2o(MOD)
print("entry file off", hex(o))
vo, no, nso = struct.unpack_from("<iii", data, o)
print("value_offset=%d name_offset=%d ns_offset=%d" % (vo, no, nso))
val = (MOD + vo) & 0xffffffffffffffff
nameptr = (MOD + no) & 0xffffffffffffffff
print("value addr = %s" % hex(val))
print("name addr  = %s" % hex(nameptr))
print("name       =", read_cstr(nameptr))
