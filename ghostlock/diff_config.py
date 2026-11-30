
import re, sys
def load(p):
    d = {}
    for line in open(p, encoding="utf-8", errors="replace"):
        line = line.strip()
        m = re.match(r"^(CONFIG_[A-Za-z0-9_]+)=(.*)$", line)
        if m: d[m.group(1)] = m.group(2)
        m = re.match(r"^# (CONFIG_[A-Za-z0-9_]+) is not set$", line)
        if m: d[m.group(1)] = "n"
    return d
dev = load("/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/device_config")
our = load("/home/builder/kernel-54/out/.config")
keys = sorted(set(dev) | set(our))
diffs = [(k, our.get(k, "<absent>"), dev.get(k, "<absent>")) for k in keys if dev.get(k) != our.get(k)]
print("total keys dev=%d our=%d diffs=%d" % (len(dev), len(our), len(diffs)))
interesting = ("MODULE", "CFI", "STACKPROTECTOR", "MODVERSIONS", "KALLSYMS", "SYSFS", "LIVEPATCH", "TRACE", "FTRACE", "BUG", "JUMP_LABEL", "KPROBE", "PERF", "UNWINDER", "LTO", "CC_IS", "CLANG", "GCC", "ARM64_", "PREEMPT", "SMP", "RANDOMIZE")
for k, o, d in diffs:
    if any(t in k for t in interesting):
        print("%-45s our=%-12s dev=%s" % (k, o, d))
print("=== total diff count listed above ===")
