import io, sys
# 1) thread_info.h: add 56 bytes vendor padding after flags
p = "/home/builder/kernel-54/arch/arm64/include/asm/thread_info.h"
s = open(p).read()
anchor = "\tunsigned long\t\tflags;\t\t/* low level flags */\n"
if "__vivo_pad_ti" not in s:
    assert anchor in s, "anchor not found"
    s = s.replace(anchor, anchor + "\t/* BBK/vivo vendor fields: 56 bytes before addr_limit (dev layout) */\n\tunsigned long\t\t__vivo_pad_ti[7];\n", 1)
    open(p, "w").write(s)
    print("thread_info patched")
else:
    print("thread_info already patched")

# 2) sched.h: add 0xd0 padding before dl
p2 = "/home/builder/kernel-54/include/linux/sched.h"
s2 = open(p2).read()
anchor2 = "\tstruct sched_dl_entity\t\tdl;\n"
if "__vivo_pad_dl" not in s2:
    assert anchor2 in s2, "anchor2 not found"
    s2 = s2.replace(anchor2, "\t/* BBK/vivo vendor sched fields: 0xd0 bytes (dev layout) */\n\tunsigned char\t\t\t__vivo_pad_dl[0xd0];\n" + anchor2, 1)
    open(p2, "w").write(s2)
    print("sched.h patched")
else:
    print("sched.h already patched")
