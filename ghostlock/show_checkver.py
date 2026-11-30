
p = "/home/builder/kernel-54/kernel/module.c"
lines = open(p, encoding="utf-8", errors="replace").read().split("\n")
# find check_version / check_modstruct_version definitions
import re
for i, l in enumerate(lines):
    if re.search(r"^\s*(static\s+)?(int|inline int)\s+check_(version|modstruct_version)\s*\(", l):
        print("===== line", i+1, "=====")
        for k in range(i, min(i+70, len(lines))):
            print("%5d: %s" % (k+1, lines[k]))
            if k > i and lines[k].strip() == "}" :
                break
