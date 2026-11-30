import io
p = "/home/builder/ksunext/kernel/core/init.c"
s = io.open(p, encoding="utf-8").read()
assert "0600" in s
s = s.replace('O_WRONLY | O_CREAT | O_APPEND, 0600', 'O_WRONLY | O_CREAT | O_APPEND, 0666')
io.open(p, "w", encoding="utf-8").write(s)
print("mode -> 0666 ok")
