
p = "/home/builder/kernel-54/include/linux/module.h"
lines = open(p, encoding="utf-8", errors="replace").read().split("\n")
start = next(i for i, l in enumerate(lines) if l.strip().startswith("struct module {"))
for i in range(start, start+90):
    print("%5d: %s" % (i+1, lines[i]))
    if i > start and lines[i].strip() == "};" : break
