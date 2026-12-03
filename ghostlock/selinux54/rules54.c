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

    /*
     * Module sepolicy.rule support (Zygisk Next / Vector).
     *
     * ksud cannot load /data/adb/modules/<name>/sepolicy.rule on this tree:
     * kernel/supercall/dispatch.c keeps the 5.4 handle_sepolicy() stub that
     * returns -EINVAL, so KSU_SET_SEPOLICY always fails with "Invalid
     * argument" and those rules never reach the live policy. Vector then
     * reports "SELinux policy not loaded" and its dex2oat wrapper cannot
     * use the xposed_file branch (the type does not exist).
     *
     * Translate the module rules here, inside the same in-place transaction,
     * so the live policydb matches what the modules expect. Keep this in
     * sync with /data/adb/modules/zygisk_vector/sepolicy.rule and
     * /data/adb/modules/zygisksu/sepolicy.rule.
     */

    /* zygisksu */
    ksu_allow(db, "zygote", "zygote", "capability", "sys_chroot");
    ksu_allow(db, "zygote", "nsfs", "file", "open");
    ksu_allow(db, "zygote", "nsfs", "file", "read");
    ksu_allow(db, "zygote", "unlabeled", "file", "open");
    ksu_allow(db, "zygote", "unlabeled", "file", "read");
    ksu_allow(db, "zygote", "unlabeled", "file", "getattr");
    ksu_type(db, "unshare_lock_file", "file_type");
    ksu_allow(db, "zygote", "unshare_lock_file", "file", "read");
    ksu_allow(db, "zygote", "unshare_lock_file", "file", "write");
    ksu_allow(db, "zygote", "unshare_lock_file", "file", "lock");

    /* zygisk_vector */
    ksu_allow(db, "dex2oat", "dex2oat_exec", "file", "execute_no_trans");
    ksu_allow(db, "dex2oat", "system_linker_exec", "file", "execute_no_trans");
    ksu_allow(db, "shell", "shell", "dir", "write");

    ksu_type(db, "xposed_file", "file_type");
    ksu_typeattribute(db, "xposed_file", "mlstrustedobject");
    ksu_allow(db, "dex2oat", "xposed_file", "file", ALL);
    ksu_allow(db, "dex2oat", "xposed_file", "dir", ALL);
    ksu_allow(db, "installd", "xposed_file", "file", ALL);
    ksu_allow(db, "installd", "xposed_file", "dir", ALL);
    ksu_allow(db, "isolated_app", "xposed_file", "file", ALL);
    ksu_allow(db, "isolated_app", "xposed_file", "dir", ALL);
    ksu_allow(db, "shell", "xposed_file", "file", ALL);
    ksu_allow(db, "shell", "xposed_file", "dir", ALL);

    ksu_allow(db, "dex2oat", "unlabeled", "file", ALL);
    ksu_allow(db, "dex2oat", "tmpfs", "file", ALL);
    ksu_allow(db, "zygote", "dex2oat", "unix_stream_socket", ALL);

    ksu_type(db, "xposed_data", "file_type");
    ksu_typeattribute(db, "xposed_data", "mlstrustedobject");
    ksu_allow(db, "domain", "xposed_data", "file", ALL);
    ksu_allow(db, "domain", "xposed_data", "dir", ALL);

    /*
     * Network: keep stock effective access for packet/netif/node checks.
     *
     * On this device the secmark (packet) and peer-label (netif/node) hooks
     * can be active while the outgoing skb carries no secmark label, so the
     * target context is u:object_r:unlabeled:s0. The stock CIL has no
     * "(allow ... (packet ...))" rule for that pair, therefore once SELinux
     * flips to enforcing every packet is dropped with
     * NF_DROP_ERR(-ECONNREFUSED): WiFi associates and gets an address inside
     * the permissive punch window, then the network dies at setenforce 1.
     * Observed denials (permissive=0 while enforcing):
     *   { send }   comm="Dns_101_10005" scontext=u:r:netd:s0
     *              tcontext=u:object_r:unlabeled:s0 tclass=packet
     *   { egress } / { ingress } tclass=netif
     *   { sendto } tclass=node
     * Grant them instead of blackholing traffic.
     */
    ksu_allow(db, "domain", "unlabeled", "packet", "send");
    ksu_allow(db, "domain", "unlabeled", "packet", "recv");
    ksu_allow(db, "kernel", "unlabeled", "packet", "send");
    ksu_allow(db, "kernel", "unlabeled", "packet", "recv");
    ksu_allow(db, "domain", "netif", "netif", "ingress");
    ksu_allow(db, "domain", "netif", "netif", "egress");
    ksu_allow(db, "kernel", "netif", "netif", "ingress");
    ksu_allow(db, "kernel", "netif", "netif", "egress");
    ksu_allow(db, "domain", "node", "node", "sendto");
    ksu_allow(db, "domain", "node", "node", "recvfrom");
    ksu_allow(db, "kernel", "node", "node", "sendto");
    ksu_allow(db, "kernel", "node", "node", "recvfrom");

    /*
     * Ingress side.  selinux_inet_sys_rcv_skb() checks (peer_sid, if_sid) and
     * selinux_sock_rcv_skb_compat() checks (peer_sid, node_sid, skb->secmark):
     * the *source* of those decisions is the packet peer label, which on this
     * device is u:object_r:unlabeled:s0.  Without the allows below the replies
     * that come back for our DNS/TCP packets are dropped, so the device keeps
     * a valid lease and gateway ARP entry but cannot reach anything
     * (observed: { ingress } comm="dp_rx_thread_0" netif=wlan0
     *  scontext=u:object_r:unlabeled:s0 tcontext=u:object_r:netif:s0).
     */
    ksu_allow(db, "unlabeled", "netif", "netif", "ingress");
    ksu_allow(db, "unlabeled", "netif", "netif", "egress");
    ksu_allow(db, "unlabeled", "node", "node", "recvfrom");
    ksu_allow(db, "unlabeled", "node", "node", "sendto");
    ksu_allow(db, "unlabeled", "unlabeled", "packet", "recv");
    ksu_allow(db, "unlabeled", "unlabeled", "packet", "send");

    /*
     * Peer label check on inbound skbs.  When the peer-label path is active,
     * selinux_socket_sock_rcv_skb() does
     *   avc_has_perm(sk_sid, peer_sid, SECCLASS_PEER, PEER__RECV, &ad)
     * and returns the error to the netfilter hook, which drops the packet.
     * The stock CIL contains no "(peer ...)" allow at all, and the peer sid of
     * an unlabeled inbound packet is u:object_r:unlabeled:s0, so every reply
     * (DNS, TCP handshake, UDP) is dropped once the path is active:
     *   { recv } comm="dp_rx_thread_0" sctx=u:r:netd:s0
     *            tctx=u:object_r:unlabeled:s0 tclass=peer
     */
    ksu_allow(db, "domain", "unlabeled", "peer", "recv");
    ksu_allow(db, "kernel", "unlabeled", "peer", "recv");
    ksu_allow(db, "unlabeled", "unlabeled", "peer", "recv");

    pr_info("KSU54 policycap: netpeer=%d openperm=%d extsock=%d alwaysnet=%d cgroupsec=%d nnp=%d enforcing=%d\n",
            selinux_state.policycap[POLICYDB_CAPABILITY_NETPEER],
            selinux_state.policycap[POLICYDB_CAPABILITY_OPENPERM],
            selinux_state.policycap[POLICYDB_CAPABILITY_EXTSOCKCLASS],
            selinux_state.policycap[POLICYDB_CAPABILITY_ALWAYSNETWORK],
            selinux_state.policycap[POLICYDB_CAPABILITY_CGROUPSECLABEL],
            selinux_state.policycap[POLICYDB_CAPABILITY_NNP_NOSUID_TRANSITION],
            enforcing_enabled(&selinux_state));

    seqno = ++selinux_state.ss->latest_granting;
    write_unlock(&selinux_state.ss->policy_rwlock);

    ksu_reset_avc_cache(seqno);

    pr_info("KernelSU SELinux rules applied (5.4 in-place), latest_granting=%u\n", seqno);
}

#endif /* LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0) */
