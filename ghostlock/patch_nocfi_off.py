import re, sys
K = "/home/builder/ksunext/kernel"
files = [
    K + "/hook/arm64/syscall_hook.c",
    K + "/hook/syscall_event_bridge.c",
]
n = 0
for p in files:
    s = open(p).read()
    s2 = s.replace("static long __nocfi ksu_syscall_dispatcher(", "static long ksu_syscall_dispatcher(")
    s2 = s2.replace("long __nocfi ksu_hook_", "long ksu_hook_")
    s2 = s2.replace("static long __nocfi ksu_hook_execve_common(", "static long ksu_hook_execve_common(")
    if s2 != s:
        open(p, "w").write(s2)
        n += 1
        print("patched", p)
print("files changed:", n)
