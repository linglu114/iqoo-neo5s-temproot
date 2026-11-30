
import struct
crc = 0xb7b3a75c
rec = struct.pack("<Q", crc) + b"module_layout" + b"\0"*(56-13)
assert len(rec) == 64
open("/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/versions.bin","wb").write(rec)
print("versions.bin crc=0x%08x" % crc)
