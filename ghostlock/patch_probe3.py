import io
p = "/home/builder/ksunext/kernel/core/init.c"
s = io.open(p, encoding="utf-8").read()
assert "/data/local/tmp/ksu_probe.txt" in s
s = s.replace("/data/local/tmp/ksu_probe.txt", "/data/local/ksu_probe.txt")
io.open(p, "w", encoding="utf-8").write(s)
print("probe path -> /data/local/ksu_probe.txt")
