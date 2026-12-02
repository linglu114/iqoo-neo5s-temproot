#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Patch KernelSU-Next v3.4.2 for Linux 5.4 SELinux policy support."""
import argparse
import os
import shutil
import sys


def die(msg):
    print("PATCH_FAIL: " + msg)
    sys.exit(1)


def read(path):
    with open(path, "r", encoding="utf-8", errors="surrogateescape") as f:
        return f.read()


def write(path, text):
    with open(path, "w", encoding="utf-8", errors="surrogateescape") as f:
        f.write(text)


def find_func_start(text, start_marker):
    idx = text.find(start_marker)
    if idx < 0:
        die("marker not found: %r" % start_marker[:60])
    return idx


def find_func_end(text, start_marker):
    idx = find_func_start(text, start_marker)
    if start_marker.rstrip().endswith("{"):
        brace = idx + start_marker.rstrip().rfind("{")
    else:
        brace = text.find("{", idx + len(start_marker))
    if brace < 0:
        die("no opening brace after: %r" % start_marker[:60])
    depth = 0
    i = brace
    while i < len(text):
        c = text[i]
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                end = i + 1
                while end < len(text) and text[end] in "\r\n":
                    end += 1
                return end
        i += 1
    die("unbalanced braces after: %r" % start_marker[:60])


def unwrap(text, tag):
    begin = "/* KSU54:%s:begin */\n#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)\n" % tag
    i = text.find(begin)
    if i < 0:
        return text, False
    endm = "#endif /* KSU54:%s */\n" % tag
    j = text.find(endm, i)
    if j < 0:
        die("end marker missing for tag " + tag)
    body_start = i + len(begin)
    eidx = text.rfind("#else\n", body_start, j)
    if eidx < 0:
        die("else marker missing for tag " + tag)
    body = text[body_start:eidx]
    if body and not body.endswith("\n"):
        body += "\n"
    return text[:i] + body + text[j + len(endm):], True


def wrap_with_54_branch(text, start_marker, else_block, tag, end_marker=None):
    if ("KSU54:%s:begin" % tag) in text:
        return text, False
    begin = find_func_start(text, start_marker)
    end = find_func_end(text, end_marker or start_marker)
    if end <= begin:
        die("bad range for tag " + tag)
    body = text[begin:end]
    block = "/* KSU54:%s:begin */\n" % tag
    block += "#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)\n"
    block += body
    if not block.endswith("\n"):
        block += "\n"
    block += "#else\n" + else_block + "#endif /* KSU54:%s */\n" % tag
    return text[:begin] + block + text[end:], True


def patch_kbuild(root):
    path = os.path.join(root, "kernel", "Kbuild")
    text = read(path)
    if "selinux/rules54.o" in text:
        return False
    anchor = "kernelsu-objs += selinux/sepolicy.o\n"
    if anchor not in text:
        die("Kbuild anchor missing")
    text = text.replace(anchor, anchor + "kernelsu-objs += selinux/rules54.o\n", 1)
    write(path, text)
    return True


def patch_sepolicy_c(root):
    path = os.path.join(root, "kernel", "selinux", "sepolicy.c")
    text = read(path)

    for tag in ("add_filename_trans", "sepolicy-dup", "sepolicy-len"):
        text, _ = unwrap(text, tag)

    text, _ = wrap_with_54_branch(
        text,
        "static bool add_filename_trans(struct policydb *db, const char *s,\n"
        "                               const char *t, const char *c, const char *d,\n"
        "                               const char *o)\n{",
        "static bool add_filename_trans(struct policydb *db, const char *s,\n"
        "                               const char *t, const char *c, const char *d,\n"
        "                               const char *o)\n"
        "{\n"
        "    return false;\n"
        "}\n",
        "add_filename_trans",
    )

    text, _ = wrap_with_54_branch(
        text,
        "void ksu_destroy_sepolicy(struct selinux_policy *pol)\n{",
        "",
        "sepolicy-dup",
        end_marker="struct selinux_policy *ksu_dup_sepolicy(struct selinux_policy *old_pol)\n{",
    )

    text, _ = wrap_with_54_branch(
        text,
        "static int ksu_policydb_sync_len(struct policydb *db, const char *tag)\n{",
        "int ksu_policydb_fixup_len(struct policydb *db, const char *tag)\n"
        "{\n"
        "    return 0;\n"
        "}\n",
        "sepolicy-len",
        end_marker="int ksu_policydb_fixup_len(struct policydb *db, const char *tag)\n{",
    )

    write(path, text)
    return True


def patch_sepolicy_h(root):
    path = os.path.join(root, "kernel", "selinux", "sepolicy.h")
    text = read(path)
    if "KSU54:sepolicy.h" in text:
        return False
    old = (
        "struct selinux_policy *ksu_dup_sepolicy(struct selinux_policy *old_pol);\n"
        "\n"
        "int ksu_policydb_fixup_len(struct policydb *db, const char *tag);\n"
        "\n"
        "void ksu_destroy_sepolicy(struct selinux_policy *orig);\n"
    )
    if old not in text:
        die("sepolicy.h declaration block missing")
    new = (
        "/* KSU54:sepolicy.h:begin */\n"
        "#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)\n"
        "struct selinux_policy *ksu_dup_sepolicy(struct selinux_policy *old_pol);\n"
        "\n"
        "int ksu_policydb_fixup_len(struct policydb *db, const char *tag);\n"
        "\n"
        "void ksu_destroy_sepolicy(struct selinux_policy *orig);\n"
        "#endif /* KSU54:sepolicy.h */\n"
    )
    text = text.replace(old, new, 1)
    if "#include <linux/version.h>" not in text:
        text = text.replace(
            "#include <linux/types.h>\n",
            "#include <linux/types.h>\n#include <linux/version.h>\n",
            1,
        )
    write(path, text)
    return True


def patch_selinux_h(root):
    path = os.path.join(root, "kernel", "selinux", "selinux.h")
    text = read(path)
    if "KSU54:selinux.h" in text:
        return False
    old = (
        "/* 5.4 port: SELinux policy injection needs struct selinux_policy (5.5+) */\n"
        "#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 10, 0)\n"
        "static inline void apply_kernelsu_rules(void) { }\n"
        "#else\n"
        "void apply_kernelsu_rules();\n"
        "#endif\n"
    )
    if old not in text:
        die("selinux.h apply_kernelsu_rules block missing")
    new = (
        "/* KSU54:selinux.h:begin */\n"
        "void apply_kernelsu_rules(void);\n"
        "/* KSU54:selinux.h:end */\n"
    )
    text = text.replace(old, new, 1)
    write(path, text)
    return True


def patch_rules_c(root):
    path = os.path.join(root, "kernel", "selinux", "rules.c")
    text = read(path)
    if "KSU54:rules.c:begin" in text:
        return False
    first_include = text.find("#include")
    if first_include < 0:
        die("rules.c has no include")
    guard = (
        "/* KSU54:rules.c:begin */\n"
        "#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)\n"
        "/* struct selinux_policy exists from 5.5 on; 5.4 uses rules54.c */\n"
    )
    text = text[:first_include] + guard + text[first_include:]
    if not text.endswith("\n"):
        text += "\n"
    text += "#endif /* KSU54:rules.c */\n"
    write(path, text)
    return True


def install_rules54(root, here):
    src = os.path.join(here, "selinux54", "rules54.c")
    dst = os.path.join(root, "kernel", "selinux", "rules54.c")
    if not os.path.isfile(src):
        die("template missing: " + src)
    shutil.copyfile(src, dst)
    return True


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ksu-root", default="/home/builder/ksunext")
    args = ap.parse_args()
    root = os.path.abspath(args.ksu_root)
    here = os.path.dirname(os.path.abspath(__file__))
    if not os.path.isfile(os.path.join(root, "kernel", "selinux", "rules.c")):
        die("not a ksunext tree: " + root)

    changed = []
    if patch_kbuild(root):
        changed.append("Kbuild")
    if patch_sepolicy_c(root):
        changed.append("sepolicy.c")
    if patch_sepolicy_h(root):
        changed.append("sepolicy.h")
    if patch_selinux_h(root):
        changed.append("selinux.h")
    if patch_rules_c(root):
        changed.append("rules.c")
    install_rules54(root, here)
    changed.append("rules54.c")

    print("PATCH_OK: " + (", ".join(changed) if changed else "already patched"))


if __name__ == "__main__":
    main()
