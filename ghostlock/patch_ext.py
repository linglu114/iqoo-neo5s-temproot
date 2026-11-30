
p = "/home/builder/ksunext/kernel/infra/su_mount_ns.c"
src = open(p, encoding="utf-8").read()
old = "extern long do_mount(const char *dev_name, struct path *path,"
new = "extern int path_mount(const char *dev_name, struct path *path,"
assert old in src
src = src.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(src)
print("extern declaration restored to path_mount")
