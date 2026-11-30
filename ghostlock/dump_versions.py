
import struct, sys
p = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/stock1.ko"
data = open(p, "rb").read()
# parse ELF64 section headers
e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
e_shentsize = struct.unpack_from("<H", data, 0x3A)[0]
e_shnum = struct.unpack_from("<H", data, 0x3C)[0]
e_shstrndx = struct.unpack_from("<H", data, 0x3E)[0]
def shdr(i):
    off = e_shoff + i*e_shentsize
    name, typ, flags, addr, offset, size, link, info, align, entsize = struct.unpack_from("<IIQQQQIIQQ", data, off)
    return dict(name=name, type=typ, flags=flags, addr=addr, off=offset, size=size, link=link, info=info, entsize=entsize)
shstr = shdr(e_shstrndx)
shstrtab = data[shstr["off"]:shstr["off"]+shstr["size"]]
def sname(idx):
    e = shstrtab.find(b"\0", idx)
    return shstrtab[idx:e].decode()
for i in range(e_shnum):
    s = shdr(i)
    n = sname(s["name"])
    if n in ("__versions", ".gnu.linkonce.this_module"):
        print("section %d %s off=0x%x size=0x%x" % (i, n, s["off"], s["size"]))
        if n == "__versions":
            blob = data[s["off"]:s["off"]+s["size"]]
            rec = 64
            print("records:", s["size"]//rec, "remainder:", s["size"]%rec)
            for k in range(s["size"]//rec):
                crc, = struct.unpack_from("<Q", blob, k*rec)
                nm = blob[k*rec+8:k*rec+64].split(b"\0")[0].decode(errors="replace")
                if nm in ("module_layout", "printk", "kallsyms_lookup_name"):
                    print("  %-24s crc=0x%x" % (nm, crc))
