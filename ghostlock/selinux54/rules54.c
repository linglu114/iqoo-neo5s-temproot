// SPDX-License-Identifier: GPL-2.0
/*
 * KernelSU-Next SELinux rules for Linux 5.4 kernel trees.
 *
 * 5.4 does not have "struct selinux_policy" (introduced in 5.5): the live
 * policydb is embedded in selinux_state.ss. We modify that policydb in place
 * instead of duplicating/replacing a policy object, then publish the new
 * rules by bumping latest_granting and resetting the AVC.
 *
 * This file is a no-op on kernels >= 5.10, where rules.c is used instead.
 */

#include <linux/version.h>

#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)

#include <linux/rcupdate.h>
#include <linux/uaccess.h>
#include <linux/types.h>
#include <linux/lockdep.h>
#include <linux/slab.h>
#include <linux/string.h>

#include "security.h"
#include "uapi/selinux.h"
#include "klog.h" // IWYU pragma: keep
#include "selinux.h"
#include "sepolicy.h"
#include "ss/services.h"
#include "linux/lsm_audit.h" // IWYU pragma: keep
#include "xfrm.h"

#define ALL NULL

extern int avc_ss_reset(struct selinux_avc *avc, u32 seqno);

static void ksu_reset_avc_cache(u32 seqno)
{
    struct selinux_avc *avc = selinux_state.avc;

    avc_ss_reset(avc, seqno);
    selnl_notify_policyload(seqno);
    selinux_status_update_policyload(&selinux_state, seqno);
    selinux_xfrm_notify_policyload();
}

void apply_kernelsu_rules(void)
{
    struct policydb *db;
    u32 seqno;

    if (!selinux_state.initialized) {
        pr_warn("SELinux disabled. Skipping SELinux rules application.\n");
        return;
    }

    write_lock(&selinux_state.ss->policy_rwlock);
    db = &selinux_state.ss->policydb;

    ksu_type(db, KERNEL_SU_DOMAIN, "domain");
    ksu_permissive(db, KERNEL_SU_DOMAIN);
    ksu_typeattribute(db, KERNEL_SU_DOMAIN, "mlstrustedsubject");
    ksu_typeattribute(db, KERNEL_SU_DOMAIN, "netdomain");
    ksu_typeattribute(db, KERNEL_SU_DOMAIN, "bluetoothdomain");

    /* Create unconstrained file type */
    ksu_type(db, KERNEL_SU_FILE, "file_type");
    ksu_typeattribute(db, KERNEL_SU_FILE, "mlstrustedobject");
    ksu_allow(db, "domain", KERNEL_SU_FILE, ALL, ALL);

    /* allow all! */
    ksu_allow(db, KERNEL_SU_DOMAIN, ALL, ALL, ALL);

    /* allow us do any ioctl */
    if (db->policyvers >= POLICYDB_VERSION_XPERMS_IOCTL) {
        ksu_allowxperm(db, KERNEL_SU_DOMAIN, ALL, "blk_file", ALL);
        ksu_allowxperm(db, KERNEL_SU_DOMAIN, ALL, "fifo_file", ALL);
        ksu_allowxperm(db, KERNEL_SU_DOMAIN, ALL, "chr_file", ALL);
        ksu_allowxperm(db, KERNEL_SU_DOMAIN, ALL, "file", ALL);
    }

    /* our ksud triggered by init */
    ksu_allow(db, "init", KERNEL_SU_DOMAIN, ALL, ALL);

    /* copied from Magisk rules */
    /* suRights */
    ksu_allow(db, "servicemanager", KERNEL_SU_DOMAIN, "dir", "search");
    ksu_allow(db, "servicemanager", KERNEL_SU_DOMAIN, "dir", "read");
    ksu_allow(db, "servicemanager", KERNEL_SU_DOMAIN, "file", "open");
    ksu_allow(db, "servicemanager", KERNEL_SU_DOMAIN, "file", "read");
    ksu_allow(db, "servicemanager", KERNEL_SU_DOMAIN, "process", "getattr");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "process", "sigchld");

    /* allowLog */
    ksu_allow(db, "logd", KERNEL_SU_DOMAIN, "dir", "search");
    ksu_allow(db, "logd", KERNEL_SU_DOMAIN, "file", "read");
    ksu_allow(db, "logd", KERNEL_SU_DOMAIN, "file", "open");
    ksu_allow(db, "logd", KERNEL_SU_DOMAIN, "file", "getattr");

    /* dumpsys, send fd */
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "fd", "use");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "fifo_file", "write");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "fifo_file", "read");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "fifo_file", "open");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "fifo_file", "getattr");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "unix_stream_socket", "read");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "unix_stream_socket", "write");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "unix_stream_socket", "connectto");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "unix_stream_socket", "getopt");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "unix_stream_socket", "getattr");

    /* use memfd created by su domain */
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "memfd_file", "execute");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "memfd_file", "getattr");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "memfd_file", "map");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "memfd_file", "read");
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "memfd_file", "write");

    /* bootctl */
    ksu_allow(db, "hwservicemanager", KERNEL_SU_DOMAIN, "dir", "search");
    ksu_allow(db, "hwservicemanager", KERNEL_SU_DOMAIN, "file", "read");
    ksu_allow(db, "hwservicemanager", KERNEL_SU_DOMAIN, "file", "open");
    ksu_allow(db, "hwservicemanager", KERNEL_SU_DOMAIN, "process", "getattr");

    /* Allow all binder transactions */
    ksu_allow(db, "domain", KERNEL_SU_DOMAIN, "binder", ALL);

    /* Let logd get root process attr */
    ksu_allow(db, "logd", KERNEL_SU_DOMAIN, "process", "getattr");

    /* Allow system server kill su process */
    ksu_allow(db, "system_server", KERNEL_SU_DOMAIN, "process", "getpgid");
    ksu_allow(db, "system_server", KERNEL_SU_DOMAIN, "process", "sigkill");

    /*
     * Injected-code userspace (Zygisk Next / Vector).
     * Without these, zygote/system_server abort with execmem denials once
     * SELinux is enforcing even though the su side is fully allowed.
     */
    ksu_allow(db, "zygote", "zygote", "process", "execmem");
    ksu_allow(db, "system_server", "system_server", "process", "execmem");

    seqno = ++selinux_state.ss->latest_granting;
    write_unlock(&selinux_state.ss->policy_rwlock);

    ksu_reset_avc_cache(seqno);

    pr_info("KernelSU SELinux rules applied (5.4 in-place), latest_granting=%u\n", seqno);
}

#endif /* LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0) */
