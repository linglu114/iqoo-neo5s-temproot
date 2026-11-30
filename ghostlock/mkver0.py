
import struct
rec = struct.pack("<Q", 0) + b"module_layout" + b"\0"*(56-13)
assert len(rec) == 64
open("/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/versions.bin","wb").write(rec)
print("versions.bin with crc=0 written")
