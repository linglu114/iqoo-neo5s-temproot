import sys
P="/home/builder/ksunext/kernel/manager/throne_tracker.c"
s=open(P,encoding="utf-8").read()
old1="""		if (!uid || !package) {
			kfree(data);
			pr_err("update_uid: package or uid is NULL!\\n");
			break;
		}"""
new1="""		if (!uid || !package) {
			kfree(data);
			pr_err("update_uid: package or uid is NULL! line=[%s]\\n", buf);
			line_start = pos;
			continue;
		}"""
old2="""		if (kstrtou32(uid, 10, &res)) {
			kfree(data);
			pr_err("update_uid: uid parse err\\n");
			break;
		}"""
new2="""		if (kstrtou32(uid, 10, &res)) {
			kfree(data);
			pr_err("update_uid: uid parse err line=[%s]\\n", buf);
			line_start = pos;
			continue;
		}"""
for o,n in ((old1,new1),(old2,new2)):
    if s.count(o)!=1: print("MISS",repr(o[:40]),s.count(o)); sys.exit(1)
    s=s.replace(o,n)
open(P,"w",encoding="utf-8").write(s)
print("OK throne parse patched")