#!/usr/bin/env python3
# 把 AOSP 5.4.302 布局的 .gnu.linkonce.this_module 重排成 vivo 5.4.281 设备布局
# 设备实测: init @0x188(392), core_layout @0x1c0(448), init_layout @0x210(528),
#           kallsyms @0x2a8(680), core_kallsyms @0x2b0(688), exit @0x378(888), 总大小 0x3c0
# 源码    : init @0x178(376), core_layout @0x180(384), init_layout @0x1d0(464),
#           kallsyms @0x268(616), core_kallsyms @0x270(624), exit @0x338(824), 总大小 0x380
# 映射    : [0,0x178) 原样 | 16B 0 | init(8B) | 48B 0 | [0x180,0x380) 原样
import struct, sys

def parse(data):
    e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
    e_shentsize = struct.unpack_from("<H", data, 0x3a)[0]
    e_shnum = struct.unpack_from("<H", data, 0x3c)[0]
    e_shstrndx = struct.unpack_from("<H", data, 0x3e)[0]
    hdrs = []
    for i in range(e_shnum):
        h = struct.unpack_from("<IIQQQQIIQQ", data, e_shoff + i * e_shentsize)
        hdrs.append(dict(idx=i, name_off=h[0], type=h[1], flags=h[2], addr=h[3],
                         off=h[4], size=h[5], link=h[6], info=h[7], align=h[8], entsize=h[9]))
    shstr = hdrs[e_shstrndx]
    base = shstr["off"]
    for h in hdrs:
        o = base + h["name_off"]
        e = data.index(b"\x00", o)
        h["name"] = data[o:e].decode(errors="replace")
    return dict(e_shoff=e_shoff, entsize=e_shentsize, hdrs=hdrs)

def find(p, name):
    for h in p["hdrs"]:
        if h["name"] == name:
            return h
    raise KeyError(name)

def replace_section(data, name, newdata):
    p = parse(data)
    h = find(p, name)
    off, old = h["off"], h["size"]
    delta = len(newdata) - old
    new = bytearray(data[:off] + newdata + data[off + old:])
    new_shoff = p["e_shoff"] + (delta if p["e_shoff"] > off else 0)
    struct.pack_into("<Q", new, 0x28, new_shoff)
    for i in range(len(p["hdrs"])):
        hh = p["hdrs"][i]
        base = new_shoff + i * p["entsize"]
        sh_off = hh["off"]
        sh_size = hh["size"]
        if hh["name"] == name:
            new_off, new_size = sh_off, len(newdata)
        elif sh_off > off:
            new_off, new_size = sh_off + delta, sh_size
        else:
            new_off, new_size = sh_off, sh_size
        struct.pack_into("<Q", new, base + 24, new_off)
        struct.pack_into("<Q", new, base + 32, new_size)
    return bytes(new)

def get_section(data, name):
    p = parse(data)
    h = find(p, name)
    return data[h["off"]:h["off"] + h["size"]]

def main():
    ko, out = sys.argv[1], sys.argv[2]
    data = open(ko, "rb").read()
    tm = get_section(data, ".gnu.linkonce.this_module")
    assert len(tm) == 0x380, "this_module size %#x != 0x380" % len(tm)
    print("module name:", tm[0x18:0x38].split(b"\x00")[0])
    new_tm = bytearray(0x3c0)
    new_tm[0:0x178] = tm[0:0x178]
    new_tm[0x178:0x188] = b"\x00" * 16
    new_tm[0x188:0x190] = tm[0x178:0x180]
    new_tm[0x190:0x1c0] = b"\x00" * 48
    new_tm[0x1c0:0x3c0] = tm[0x180:0x380]
    data = replace_section(data, ".gnu.linkonce.this_module", bytes(new_tm))

    r = find(parse(data), ".rela.gnu.linkonce.this_module")
    d = bytearray(data)
    for i in range(r["size"] // 24):
        o = r["off"] + i * 24
        r_off = struct.unpack_from("<Q", d, o)[0]
        m = {0x178: 0x188, 0x338: 0x378}.get(r_off)
        if m:
            struct.pack_into("<Q", d, o, m)
            print("rela %#x -> %#x" % (r_off, m))
        else:
            print("rela keep %#x" % r_off)
    data = bytes(d)

    mi = get_section(data, ".modinfo")
    old = None
    for entry in mi.split(b"\x00"):
        if entry.startswith(b"vermagic="):
            old = entry
    assert old, "no vermagic"
    new = b"vermagic=5.4.281-qgki-g00caa393cdd5 SMP preempt mod_unload modversions aarch64"
    data = replace_section(data, ".modinfo", mi.replace(old, new))

    mi = get_section(data, ".modinfo")
    parts = [e for e in mi.split(b"\x00") if not e.startswith(b"import_ns=")]
    data = replace_section(data, ".modinfo", b"\x00".join(parts))

    open(out, "wb").write(data)
    print("wrote", out, len(data), "bytes")

main()
