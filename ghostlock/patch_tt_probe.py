import sys
p = "/home/builder/ksunext/kernel/manager/throne_tracker.c"
s = open(p).read()
if "KSU_TT_PROBE" in s:
    print("already"); sys.exit(0)
anchor = '#include "manager/throne_tracker.h"\n'
inject = anchor + """
#ifdef KSU_PROBE_ENABLED
extern void pm_probe(const char *tag, unsigned long a, unsigned long b, unsigned long c);
#define KSU_TT_PROBE
#define TT0(x) pm_probe(x, 0, 0, 0)
#define TT1(x, a) pm_probe(x, (unsigned long)(a), 0, 0)
#else
#define TT0(x) do { } while (0)
#define TT1(x, a) do { } while (0)
#endif
"""
if anchor not in s:
    print("anchor missing"); sys.exit(1)
s = s.replace(anchor, inject, 1)

reps = [
("""	mutex_lock(&throne_tracker_mutex);
	const struct cred *old_cred = override_creds(ksu_cred);
	struct file *fp = filp_open(SYSTEM_PACKAGES_LIST_PATH, O_RDONLY, 0);
	if (IS_ERR(fp)) {""",
"""	mutex_lock(&throne_tracker_mutex);
	TT0("TT1 enter");
	const struct cred *old_cred = override_creds(ksu_cred);
	TT0("TT2 after override_creds");
	struct file *fp = filp_open(SYSTEM_PACKAGES_LIST_PATH, O_RDONLY, 0);
	TT1("TT3 after filp_open packages.list", PTR_ERR(fp));
	if (IS_ERR(fp)) {"""),
("""	filp_close(fp, 0);

	// now update uid list""",
"""	filp_close(fp, 0);
	TT0("TT4 after read+close packages.list");

	// now update uid list"""),
("""	if (need_rescan) {
		// If the apk path still exists""",
"""	TT1("TT5 need_rescan", need_rescan);
	if (need_rescan) {
		// If the apk path still exists"""),
("""		search_manager("/data/app", 2, &uid_list);
		pr_info("Search manager finished\\n");
	}""",
"""		TT0("TT6 before search_manager");
		search_manager("/data/app", 2, &uid_list);
		TT0("TT7 after search_manager");
		pr_info("Search manager finished\\n");
	}"""),
("""prune:
	// then prune the allowlist
	ksu_prune_allowlist(is_uid_exist, &uid_list);""",
"""prune:
	TT0("TT8 before prune_allowlist");
	// then prune the allowlist
	ksu_prune_allowlist(is_uid_exist, &uid_list);
	TT0("TT9 after prune_allowlist");"""),
]
for o, n in reps:
    if o not in s:
        print("MISS:", o[:40].replace("\n","\\n")); sys.exit(1)
    s = s.replace(o, n, 1)
open(p, "w").write(s)
print("throne_tracker probes ok")
