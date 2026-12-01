#include <linux/module.h>
#include <linux/utsname.h>
#include <linux/string.h>
#include <linux/printk.h>

/* GhostLock punches a byte into init_uts_ns.name.sysname, which makes every
 * freshly-exec'd ART process abort in IsKernelVersionAtLeast():
 *   Check failed: strcmp(uts.sysname, "Linux") == 0
 * Restore the literal so new processes (libsu root shell, artd) can start. */
static int __init fixuts_init(void)
{
    struct new_utsname *n = &init_uts_ns.name;
    char before[sizeof(n->sysname) + 1];
    int i, bad = 0;

    memcpy(before, n->sysname, sizeof(n->sysname));
    before[sizeof(n->sysname)] = 0;
    for (i = 0; i < 5; i++) {
        if (n->sysname[i] != "Linux"[i])
            bad = 1;
    }
    pr_err("fixuts: before=[%.*s] bad=%d\n", (int)sizeof(n->sysname), before, bad);

    memset(n->sysname, 0, sizeof(n->sysname));
    memcpy(n->sysname, "Linux", 5);

    pr_err("fixuts: after=[%.*s]\n", (int)sizeof(n->sysname), n->sysname);
    return -22;
}

module_init(fixuts_init);
MODULE_LICENSE("GPL");
