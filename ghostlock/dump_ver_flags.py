
import struct
for p, want in (("/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/stock1.ko", "__versions"),
                ("/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/kernelsu_54.ko", None)):
    data = open(p, "rb").read()
    e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
    e_shentsize = struct.unpack_from("<H", data, 0x3A)[0]
    e_shnum = struct.unpack_from("<H", data, 0x3C)[0]
    e_shstrndx = struct.unpack_from("<H", data, 0x3E)[0]
    def shdr(i):
        off = e_shoff + i*e_shentsize
        return struct.unpack_from("<IIQQQQIIQQ", data, off)
    shstr = shdr(e_shstrndx)
    shstrtab = data[shstr[4]:shstr[4]+shstr[5]]
    print("===", p, "shnum", e_shnum, "shstrndx", e_shstrndx)
    for i in range(e_shnum):
        s = shdr(i)
        e = shstrtab.find(b"\0", s[0]); n = shstrtab[s[0]:e].decode()
        if n == want or (want is None and n in ("__versions", ".gnu.linkonce.this_module")):
            print("  [%d] %s type=%d flags=0x%x addr=0x%x off=0x%x size=0x%x align=%d" % (i, n, s[1], s[2], s[3], s[4], s[5], s[8]))
