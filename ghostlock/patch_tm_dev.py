import struct, sys, subprocess, os, shutil

KO = sys.argv[1]
W = r"D:/Data/Work/Project/IQOO-Neo5S"
OBJCOPY = r"D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-objcopy.exe"
VERS = W + "/ksu-build/versions.bin"
TMP = W + "/ghostlock/tm_dev.bin"
env = dict(os.environ); env["MSYS_NO_PATHCONV"] = "1"
if not os.path.exists(KO + ".origtm"):
    shutil.copy2(KO, KO + ".origtm")

def parse(data):
    e_shoff = struct.unpack_from("<Q", data, 0x28)[0]
    e_shentsize = struct.unpack_from("<H", data, 0x3a)[0]
    e_shnum = struct.unpack_from("<H", data, 0x3c)[0]
    e_shstrndx = struct.unpack_from("<H", data, 0x3e)[0]
    hdrs = []
    for i in range(e_shnum):
        o = e_shoff + i * e_shentsize
        hdrs.append(struct.unpack_from("<IIQQQQIIQQ", data, o))
    shstr_off = hdrs[e_shstrndx][4]
    out = {}
    for i, h in enumerate(hdrs):
        o = shstr_off + h[0]
        e = data.index(b"\x00", o)
        name = data[o:e].decode()
        out[name] = dict(idx=i, typ=h[1], flags=h[2], addr=h[3], off=h[4], size=h[5], link=h[6], info=h[7], align=h[8], entsize=h[9])
    return out

data = bytearray(open(KO, "rb").read())
secs = parse(data)
print("found:", [k for k in secs if "this_module" in k or "versions" in k])
tm = secs[".gnu.linkonce.this_module"]
rela = secs[".rela.gnu.linkonce.this_module"]
print("tm size", hex(tm["size"]), "off", hex(tm["off"]), "rela entsize", rela["entsize"], "size", hex(rela["size"]))

new_tm = bytearray(0x3c0)
new_tm[:tm["size"]] = data[tm["off"]:tm["off"] + tm["size"]]
print("name:", bytes(new_tm[0x18:0x21]))

changed = 0
n = rela["size"] // 24
for i in range(n):
    o = rela["off"] + i * 24
    r_off, r_info, r_add = struct.unpack_from("<QQq", data, o)
    if r_off == 0x178:
        struct.pack_into("<Q", data, o, 0x188); changed += 1; print("init 0x178 -> 0x188 (sym", r_info >> 32, ")")
    elif r_off == 0x338:
        struct.pack_into("<Q", data, o, 0x378); changed += 1; print("exit 0x338 -> 0x378 (sym", r_info >> 32, ")")
    else:
        print("unexpected rela", hex(r_off))
open(KO, "wb").write(data)
open(TMP, "wb").write(bytes(new_tm))
subprocess.run([OBJCOPY, "--update-section", ".gnu.linkonce.this_module=" + TMP, KO], check=True, env=env)
subprocess.run([OBJCOPY, "--update-section", "__versions=" + VERS, KO], check=True, env=env)
print("changed", changed, "size", os.path.getsize(KO))

data = bytearray(open(KO, "rb").read())
secs = parse(data)
for k in (".gnu.linkonce.this_module", "__versions", ".rela.gnu.linkonce.this_module"):
    s = secs[k]; print(k, "size", hex(s["size"]))
rela = secs[".rela.gnu.linkonce.this_module"]
for i in range(rela["size"] // 24):
    o = rela["off"] + i * 24
    r_off, r_info, r_add = struct.unpack_from("<QQq", data, o)
    print("  rela", hex(r_off), "sym", r_info >> 32)
v = secs["__versions"]
print("versions", data[v["off"]:v["off"] + v["size"]].hex())
