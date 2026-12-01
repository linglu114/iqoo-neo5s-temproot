import sys
p = "/home/builder/ksunext/kernel/manager/throne_tracker.c"
s = open(p).read()
if "KSU_SKIP_SEARCH_MANAGER" in s:
    print("already"); sys.exit(0)
old = """		TT0("TT6 before search_manager");
		search_manager("/data/app", 2, &uid_list);
		TT0("TT7 after search_manager");"""
new = """		TT0("TT6 before search_manager");
#ifndef KSU_SKIP_SEARCH_MANAGER
		search_manager("/data/app", 2, &uid_list);
		TT0("TT7 after search_manager");
#else
		TT0("TT6b search_manager SKIPPED");
#endif"""
if old not in s:
    print("NOT FOUND"); sys.exit(1)
open(p, "w").write(s.replace(old, new, 1))
print("KSU_SKIP_SEARCH_MANAGER guard ok")
