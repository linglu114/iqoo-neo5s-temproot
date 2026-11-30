import io, sys, os
p = "/home/builder/ksunext/kernel/core/init.c"
s = io.open(p, encoding="utf-8").read()
if "KSU_PROBE_ENABLED" in s:
    print("already patched"); sys.exit(0)

helper = '''
/* ==== probe: write a line to /data/local/tmp/ksu_probe.txt and fsync ==== */
#ifdef KSU_PROBE_ENABLED
#include <linux/namei.h>
static void ksu_probe(const char *tag)
{
    struct file *f;
    loff_t pos = 0;
    if (!tag)
        return;
    f = filp_open("/data/local/tmp/ksu_probe.txt", O_WRONLY | O_CREAT | O_APPEND, 0600);
    if (IS_ERR(f))
        return;
    kernel_write(f, tag, strlen(tag), &pos);
    kernel_write(f, "\\n", 1, &pos);
    vfs_fsync(f, 0);
    filp_close(f, NULL);
}
#define KSU_P(x) ksu_probe(x)
#else
#define KSU_P(x) do { } while (0)
#endif

struct cred *ksu_cred;
bool ksu_late_loaded;'''

old = "struct cred *ksu_cred;\nbool ksu_late_loaded;"
assert old in s
s = s.replace(old, helper, 1)

def ins_after(anchor, add, cnt=1):
    global s
    assert anchor in s, anchor[:60]
    s = s.replace(anchor, anchor + add, cnt)

ins_after("int __init kernelsu_init(void)\n{\n\tint ret;\n", '\n\tKSU_P("P01 enter");\n')

ins_after("\tksu_cred = prepare_creds();\n", '\tKSU_P("P02 prepare_creds called");\n')

ins_after("\tpr_info(\"initializing symbol resolver\\n\");\n", '\tKSU_P("P03 before symres");\n')
ins_after("\tksu_init_symbol_resolver();\n", '\tKSU_P("P04 after symres");\n')

ins_after("\tret = ksu_selinux_inode_init();\n", '\tKSU_P("P05 after selinux_inode_init");\n')

ins_after("\tksu_syscall_hook_init();\n", '\tKSU_P("P06 after syscall_hook_init");\n')
ins_after("\tksu_module_blacklist_init();\n", '\tKSU_P("P07 after module_blacklist");\n')
ins_after("\tksu_feature_init();\n", '\tKSU_P("P08 after feature_init");\n')
ins_after("\tksu_sulog_init();\n", '\tKSU_P("P09 after sulog_init");\n')
ins_after("\tksu_adb_root_init();\n", '\tKSU_P("P10 after adb_root_init");\n')
ins_after("\tksu_lsm_hook_init();\n", '\tKSU_P("P11 after lsm_hook_init");\n')
ins_after("\tksu_selinux_hide_init();\n", '\tKSU_P("P12 after selinux_hide_init");\n')
ins_after("\tksu_shell_su_adb_only_init();\n", '\tKSU_P("P13 after shell_su_adb_only");\n')
ins_after("\tksu_supercalls_init();\n", '\tKSU_P("P14 after supercalls_init");\n')
ins_after("\tksu_app_profile_init();\n", '\tKSU_P("P15 after app_profile_init");\n')

ins_after("\t\tpr_info(\"late load mode, skipping kprobe hooks\\n\");\n", '\t\tKSU_P("P16 late load branch");\n')
ins_after("\t\tapply_kernelsu_rules();\n", '\t\tKSU_P("P17 after apply_rules");\n')
ins_after("\t\tcache_sid();\n", '\t\tKSU_P("P18 after cache_sid");\n')
ins_after("\t\tsetup_ksu_cred();\n", '\t\tKSU_P("P19 after setup_ksu_cred");\n')
ins_after("\t\tescape_to_root_for_init();\n", '\t\tKSU_P("P20 after escape_to_root");\n')
ins_after("\t\tksu_allowlist_init();\n", '\t\tKSU_P("P21 after allowlist_init");\n')
ins_after("\t\tksu_load_allow_list();\n", '\t\tKSU_P("P22 after load_allow_list");\n')
ins_after("\t\tksu_syscall_hook_manager_init();\n", '\t\tKSU_P("P23 after hook_manager_init");\n')
ins_after("\t\tksu_throne_tracker_init();\n", '\t\tKSU_P("P24 after throne_tracker_init");\n')
ins_after("\t\tksu_observer_init();\n", '\t\tKSU_P("P25 after observer_init");\n')
ins_after("\t\tksu_file_wrapper_init();\n", '\t\tKSU_P("P26 after file_wrapper_init");\n')
ins_after("\t\ttrack_throne(false);\n", '\t\tKSU_P("P27 after track_throne");\n')
ins_after("\t\tksu_feature_apply_forced();\n", '\t\tKSU_P("P28 after feature_apply_forced");\n')
ins_after("\tif (!getenforce()) {\n", '\t\tKSU_P("P29 before setenforce");\n')

ins_after("#ifdef MODULE\n#ifndef CONFIG_KSU_DEBUG\n\tkobject_del(&THIS_MODULE->mkobj.kobj);", '\n\tKSU_P("P30 end");')
s = s.replace('\tKSU_P("P30 end");\n#endif\n#endif\n\treturn 0;', '\tKSU_P("P30 end");\n#endif\n#endif\n\treturn 0;')

io.open(p, "w", encoding="utf-8").write(s)
print("patched ok, KSU_P count=", s.count("KSU_P("))
