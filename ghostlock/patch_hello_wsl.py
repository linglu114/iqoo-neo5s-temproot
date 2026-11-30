import struct, sys, subprocess, os, shutil
KO = sys.argv[1]
OBJCOPY = "/usr/bin/aarch64-linux-gnu-objcopy"
VERS = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/versions.bin"
TMP = "/tmp/tm_hello.bin"

def parse(data):
    e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
    e_shentsize = struct.unpack_from("<H", data, 0x3a)[0]
    e_shnum = struct.unpack_from("<H", data, 0x3c)[0]
    e_shstrndx = struct.unpack_from("<H", data, 0x3e)[0]
    hdrs = [struct.unpack_from("<IIQQQQIIQQ", data, e_shoff + i * e_shentsize) for i in range(e_shnum)]
    shstr_off = hdrs[e_shstrndx][4]
    out = {}
    for i, h in enumerate(hdrs):
        o = shstr_off + h[0]
        e = data.index(b"\x00", o)
        out[data[o:e].decode()] = dict(idx=i, typ=h[1], flags=h[2], addr=h[3], off=h[4], size=h[5], link=h[6], info=h[7], align=h[8], entsize=h[9])
    return out

data = bytearray(open(KO, "rb").read())
secs = parse(data)
tm = secs[".gnu.linkonce.this_module"]
rela = secs[".rela.gnu.linkonce.this_module"]
print("tm", hex(tm["size"]), "rela", hex(rela["size"]))
new_tm = bytearray(0x3c0)
new_tm[:tm["size"]] = data[tm["off"]:tm["off"] + tm["size"]]
print("name", bytes(new_tm[0x18:0x20]))
for i in range(rela["size"] // 24):
    o = rela["off"] + i * 24
    r_off, r_info, r_add = struct.unpack_from("<QQq", data, o)
    n = {0x178: 0x188, 0x338: 0x378}.get(r_off)
    if n:
        struct.pack_into("<Q", data, o, n); print("rela", hex(r_off), "->", hex(n))
    else:
        print("keep", hex(r_off))
open(KO, "wb").write(data)
open(TMP, "wb").write(bytes(new_tm))
r = subprocess.run([OBJCOPY, "--update-section", ".gnu.linkonce.this_module=" + TMP, KO], capture_output=True, text=True)
print("objcopy tm rc", r.returncode, r.stderr[-300:])
r = subprocess.run([OBJCOPY, "--update-section", "__versions=" + VERS, KO], capture_output=True, text=True)
print("objcopy vers rc", r.returncode, r.stderr[-300:])
print("size", os.path.getsize(KO))
