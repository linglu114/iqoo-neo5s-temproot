
import struct
rec = struct.pack("<Q", 0x1e5b7ab7) + b"module_layout" + b"\0"*(56-13)
assert len(rec) == 64, len(rec)
open("/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/versions.bin","wb").write(rec)
print("versions.bin 64 bytes ok")
