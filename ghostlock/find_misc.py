
import re, os
base = "/home/builder/ksunext/kernel"
for root, dirs, files in os.walk(base):
    for f in files:
        if not f.endswith(".c") and not f.endswith(".h"): continue
        p = os.path.join(root, f)
        try: txt = open(p, encoding="utf-8", errors="replace").read()
        except: continue
        if "misc_register" in txt or "ksu_device" in txt:
            print("=====", p)
            lines = txt.split("\n")
            for i, l in enumerate(lines):
                if "misc_register" in l or "misc_deregister" in l or ".name" in l and "ksu" in l.lower():
                    print("%5d: %s" % (i+1, l))
