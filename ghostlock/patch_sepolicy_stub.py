
p = "/home/builder/ksunext/kernel/supercall/dispatch.c"
src = open(p, encoding="utf-8").read()
old = '''/* selinux/rules.c builds on struct selinux_policy (5.5+). Stub it on 5.4. */
static int handle_sepolicy(void __user *user_data, u64 data_len)'''
new = '''/* selinux/rules.c builds on struct selinux_policy (5.5+). Stub it on 5.4. */
int handle_sepolicy(void __user *user_data, u64 data_len)'''
assert old in src
src = src.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(src)
print("handle_sepolicy stub is now non-static")
