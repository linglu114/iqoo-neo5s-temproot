
import struct, sys
path = sys.argv[1]
data = bytearray(open(path, "rb").read())
e_shoff, = struct.unpack_from("<Q", data, 0x28)
e_shentsize, e_shnum, e_shstrndx = struct.unpack_from("<HHH", data, 0x3a)
secs = []
for i in range(e_shnum):
    off = e_shoff + i * e_shentsize
    name, typ, flags, addr, offset, size, link, info, align, entsize = struct.unpack_from("<IIQQQQIIQQ", data, off)
    secs.append(dict(name_off=name, type=typ, offset=offset, size=size, hdr_off=off))
strtab = secs[e_shstrndx]
sd = data[strtab["offset"]:strtab["offset"]+strtab["size"]]
for s in secs:
    end = sd.find(b"\0", s["name_off"])
    s["name"] = sd[s["name_off"]:end].decode("utf-8", "replace")
rela = next(s for s in secs if s["name"] == ".rela.gnu.linkonce.this_module")
n = rela["size"] // 24
for i in range(n):
    off = rela["offset"] + i*24
    r_off, = struct.unpack_from("<Q", data, off)
    newoff = {0x170: 0x188, 0x338: 0x378}.get(r_off, r_off)
    struct.pack_into("<Q", data, off, newoff)
    print("rela[%d] 0x%x -> 0x%x" % (i, r_off, newoff))
open(path, "wb").write(bytes(data))
print("patched", path)
