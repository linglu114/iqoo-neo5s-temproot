
import struct, sys

def parse_sections(data):
    e_shoff, = struct.unpack_from("<Q", data, 0x28)
    e_shentsize, e_shnum, e_shstrndx = struct.unpack_from("<HHH", data, 0x3a)
    secs = []
    for i in range(e_shnum):
        off = e_shoff + i * e_shentsize
        name, typ, flags, addr, offset, size, link, info, align, entsize = struct.unpack_from("<IIQQQQIIQQ", data, off)
        secs.append(dict(i=i, name_off=name, type=typ, flags=flags, addr=addr, offset=offset,
                         size=size, link=link, info=info, align=align, entsize=entsize, hdr_off=off))
    strtab = secs[e_shstrndx]
    sd = data[strtab["offset"]:strtab["offset"]+strtab["size"]]
    for s in secs:
        end = sd.find(b"\0", s["name_off"])
        s["name"] = sd[s["name_off"]:end].decode("utf-8", "replace")
    return secs

def main(path, out):
    data = bytearray(open(path, "rb").read())
    secs = parse_sections(data)
    tm = next(s for s in secs if s["name"] == ".gnu.linkonce.this_module")
    rela = next(s for s in secs if s["name"] == ".rela.gnu.linkonce.this_module")
    print("tm size=0x%x off=0x%x ; rela size=0x%x off=0x%x" % (tm["size"], tm["offset"], rela["size"], rela["offset"]))
    old = bytes(data[tm["offset"]:tm["offset"]+tm["size"]])
    # find module name at offset 0x18
    name = old[0x18:0x18+56].split(b"\0")[0]
    print("module name at 0x18: %r" % name)
    new = bytearray(0x3c0)
    new[0x18:0x18+len(name)+1] = name + b"\0"
    # patch relocation offsets
    r = bytearray(data[rela["offset"]:rela["offset"]+rela["size"]])
    n = len(r) // 24
    for i in range(n):
        off, info, addend = struct.unpack_from("<QQq", r, i*24)
        newoff = {0x170: 0x188, 0x338: 0x378}.get(off, off)
        struct.pack_into("<Q", r, i*24, newoff)
        print("rela[%d] 0x%x -> 0x%x" % (i, off, newoff))
    open("/tmp/tm2.bin", "wb").write(bytes(new))
    open("/tmp/rela2.bin", "wb").write(bytes(r))
    print("wrote /tmp/tm2.bin (%d) /tmp/rela2.bin (%d)" % (len(new), len(r)))

main(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else None)
