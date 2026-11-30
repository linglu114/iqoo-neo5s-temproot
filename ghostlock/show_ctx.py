
import io
p = "/home/builder/kernel-54/kernel/module.c"
lines = open(p, encoding="utf-8", errors="replace").read().split("\n")
for center in (1291, 2352, 2398, 4005):
    lo, hi = center-9, center+7
    print("===== around line %d =====" % center)
    for i in range(lo, hi):
        print("%5d: %s" % (i+1, lines[i]))
