import sys
for p in [r"D:/Data/Work/Project/IQOO-Neo5S/ghostlock/mi_stock.bin",
          r"D:/Data/Work/Project/IQOO-Neo5S/ghostlock/mi3.bin"]:
    data = open(p, "rb").read()
    print("===", p)
    for x in data.split(b"\x00"):
        if x.startswith(b"vermagic="):
            print("repr:", repr(x))
            print("len:", len(x))
