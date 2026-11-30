import struct, sys
KO = "ksu-build/kernelsu_54.ko"
data = bytearray(open(KO, "rb").read())
e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
e_shentsize = struct.unpack_from("<H", data, 0x3a)[0]
e_shnum = struct.unpack_from("<H", data, 0x3c)[0]
e_shstrndx = struct.unpack_from("<H", data, 0x3e)[0]
print("shoff", hex(e_shoff), "entsize", e_shentsize, "shnum", e_shnum, "shstrndx", e_shstrndx, "size", len(data))
def sec(i):
    o = e_shoff + i * e_shentsize
    return struct.unpack_from("<IIQQQQIIQQ", data, o)
sh = sec(e_shstrndx)
print("shstr", sh)
names = []
for i in range(e_shnum):
    n = sec(i)[0]
    o = sh[4] + n
    e = data.index(b"\x00", o)
    names.append(data[o:e].decode("utf-8", "replace"))
print(names[:8], "...", len(names))
print([x for x in names if "module" in x or "versions" in x])
