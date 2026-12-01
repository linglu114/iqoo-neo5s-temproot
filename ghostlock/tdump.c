#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/fs.h>
#include <linux/version.h>
#include <linux/uaccess.h>
#include <linux/string.h>
#include <linux/delay.h>

#define DUMP_LEN 0x2000

static char dbuf[DUMP_LEN];
static char obuf[DUMP_LEN * 3];

static int td_write(const char *path, const char *data, int len)
{
    struct file *f;
    mm_segment_t oldfs;
    int ret;
    oldfs = get_fs();
    set_fs(KERNEL_DS);
    f = filp_open(path, O_WRONLY | O_CREAT | O_TRUNC, 0666);
    if (IS_ERR(f)) {
        set_fs(oldfs);
        return (int)PTR_ERR(f);
    }
    ret = kernel_write(f, data, len, &f->f_pos);
    vfs_fsync(f, 0);
    filp_close(f, NULL);
    set_fs(oldfs);
    return ret;
}

static int __init tdump_init(void)
{
    unsigned long cur = 0;
    int i, j, n = 0;

    asm volatile("mrs %0, sp_el0" : "=r"(cur));
    memcpy(dbuf, (const void *)cur, DUMP_LEN);

    n += sprintf(obuf + n, "CUR=%016lx\n", cur);
    for (i = 0; i < DUMP_LEN; i += 32) {
        n += sprintf(obuf + n, "%04x:", i);
        for (j = 0; j < 32; j += 8) {
            unsigned long v;
            memcpy(&v, dbuf + i + j, 8);
            n += sprintf(obuf + n, " %016lx", v);
        }
        n += sprintf(obuf + n, "\n");
        if (n > (int)sizeof(obuf) - 200)
            break;
    }
    td_write("/data/local/tdump.txt", obuf, n);
    return -22;
}

static void __exit tdump_exit(void) { }
module_init(tdump_init);
module_exit(tdump_exit);
MODULE_LICENSE("GPL");
