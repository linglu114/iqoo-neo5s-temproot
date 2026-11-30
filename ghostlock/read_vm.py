
import struct
p = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock/ota/neo5s.elf"
data = open(p, "rb").read()
# .kernel: file off 0x240, vaddr 0xffffffc010080000
vaddr = 0xffffffc01211af28
off = 0x240 + (vaddr - 0xffffffc010080000)
print("file offset", hex(off))
s = data[off:off+128].split(b"\x00")[0]
print("vermagic bytes repr:", repr(s))
print("decoded:", s.decode("utf-8", "replace"))
