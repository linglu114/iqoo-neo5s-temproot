
p = "/home/builder/ksunext/kernel/infra/su_mount_ns.c"
lines = open(p, encoding="utf-8").read().split("\n")

i = next(k for k, l in enumerate(lines) if "// make root mount private" in l)
j = next(k for k, l in enumerate(lines) if "failed to make root private" in l)
k = next(x for x in range(j, len(lines)) if lines[x].strip() == "}")

guard_open = ["#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)"]
guard_close = ["#else",
               "    /* 5.4 has no path_mount(struct path *); its do_mount() takes",
               "       user-path strings, so skip making the root mount private. */",
               "#endif"]

lines = lines[:i] + guard_open + lines[i:k+1] + guard_close + lines[k+1:]
open(p, "w", encoding="utf-8").write("\n".join(lines))
print("wrapped lines", i, "..", k)
