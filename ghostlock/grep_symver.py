
import re
p = "/home/builder/kernel-54/kernel/module.c"
lines = open(p, encoding="utf-8", errors="replace").read().split("\n")
for i, l in enumerate(lines):
    if "symversion" in l or "kcrctab" in l:
        print("%5d: %s" % (i+1, l))
