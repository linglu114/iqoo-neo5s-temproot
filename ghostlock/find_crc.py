
import struct
sym_path = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock/syms_all.txt"
elf_path = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock/ota/neo5s.elf"
syms = {}
for line in open(sym_path, encoding="utf-8", errors="replace"):
    parts = line.split()
    if len(parts) >= 3:
        syms[parts[2]] = int(parts[0], 16)
for n in ("__start___ksymtab", "__stop___ksymtab", "__start___ksymtab_gpl", "__stop___ksymtab_gpl",
          "__start___kcrctab", "__stop___kcrctab", "__start___kcrctab_gpl", "__stop___kcrctab_gpl",
          "__ksymtab_module_layout", "__crc_module_layout"):
    print("%-28s %s" % (n, hex(syms[n]) if n in syms else "MISSING"))

data = open(elf_path, "rb").read()
# section table from ELF
e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
e_shentsize = struct.unpack_from("<H", data, 0x3A)[0]
e_shnum = struct.unpack_from("<H", data, 0x3C)[0]
def v2o(v):
    for i in range(e_shnum):
        off = e_shoff + i*e_shentsize
        name, typ, flags, addr, offset, size = struct.unpack_from("<IIQQQQ", data, off)
        if typ != 8 and addr <= v < addr + size:
            return offset + (v - addr)
    return None

kst = syms.get("__start___ksymtab")
if kst is not None:
    i = (syms["__ksymtab_module_layout"] - kst) // 12
    print("module_layout index in __ksymtab =", i)
    kc = syms["__start___kcrctab"] + i*8
    o = v2o(kc)
    print("kcrctab entry at", hex(kc), "file off", hex(o) if o else None)
    if o:
        ptr = struct.unpack_from("<Q", data, o)[0]
        print("-> __crc_module_layout ptr = 0x%x" % ptr)
        po = v2o(ptr)
        print("file off", hex(po) if po else None)
        if po:
            print("CRC = 0x%08x" % struct.unpack_from("<I", data, po)[0])
