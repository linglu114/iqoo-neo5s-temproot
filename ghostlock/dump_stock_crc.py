
import struct
def dump(p):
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
    print("===", p)
    for i in range(e_shnum):
        s = shdr(i)
        e = shstrtab.find(b"\0", s[0]); n = shstrtab[s[0]:e].decode()
        if n in ("__versions", ".modinfo"):
            print("  [%d] %s type=%d flags=0x%x off=0x%x size=0x%x" % (i, n, s[1], s[2], s[4], s[5]))
            if n == "__versions":
                blob = data[s[4]:s[4]+s[5]]
                for k in range(s[5]//64):
                    crc, = struct.unpack_from("<Q", blob, k*64)
                    nm = blob[k*64+8:k*64+64].split(b"\0")[0].decode(errors="replace")
                    if nm == "module_layout":
                        print("     module_layout crc = 0x%08x" % crc)
            if n == ".modinfo":
                blob = data[s[4]:s[4]+s[5]]
                for item in blob.split(b"\0"):
                    if item.startswith(b"vermagic=") or item.startswith(b"import_ns="):
                        print("     ", item.decode(errors="replace"))
for p in ("stock_cms.ko", "stock_fpc.ko", "stock1.ko"):
    try: dump("/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/" + p)
    except Exception as e: print(p, "ERR", e)
