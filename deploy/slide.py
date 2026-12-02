#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""deploy/slide.py —— 用「正对照符号」求本次开机的 KASLR slide（不猜、不依赖完整符号表）。

算法与 ghostlock/slide_neo5s.py 一致，但**只读 ctrl.txt**（addr width name 共 9 行），
所以开源仓库不需要 5 MB 的 syms_all.txt。

原理：这些函数在「采样器自己的 syscall 循环」里必然被执行，且链接期地址+宽度已知、
合计只有约 0xEB0 字节；整段 text 是 21 MB。随机取一个 2 MB 对齐的 slide，
500 个样本落进这 ~3.7 KB 的期望值是 0.09 个 ⇒ 命中峰的物理意义明确。

既可以被 deploy/ne5s.py 当模块调用（compute），也可以单独跑：
    python3 deploy/slide.py ips.txt [--ctrl ctrl.txt] [--quiet]

输出:
    SLIDE <hex>            成功（exit 0）
    NOSLIDE <原因>         证据不足，绝不猜（exit 2）
"""
import argparse
import os
import re
import sys

TEXT_DEFAULT = 0xFFFFFFC010080000   # iQOO Neo5S / 5.4.281-qgki：_text
ETEXT_DEFAULT = 0xFFFFFFC0115A0000  # _etext
STEP = 0x200000                     # KASLR 步长 2 MB
MAX_SAMPLES = 15000                 # 单次 AF_UNIX 传参上限内够用
MIN_HITS = 3                        # 低于 3 个命中判 NOSLIDE


def load_ctrl(path):
    """读 ctrl.txt: <hex addr> <hex width> <name>"""
    wins = []
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            p = line.split()
            if len(p) < 3:
                continue
            try:
                addr = int(p[0], 16)
                width = int(p[1], 16)
            except ValueError:
                continue
            if width <= 0:
                continue
            wins.append((addr, width, " ".join(p[2:])))
    if not wins:
        raise SystemExit("ctrl.txt 里没有可用的窗口: %s" % path)
    return wins


def load_ips(path):
    ips = []
    pat = re.compile(r"([0-9a-f]{12,16})\s*$")
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            m = pat.search(line.strip())
            if not m:
                continue
            v = int(m.group(1), 16)
            if v >= 0xFFFF000000000000:      # 只要高半区（内核 text / 模块 / vmalloc）
                ips.append(v)
    return sorted(ips)   # 不去重：perfips 会重复采到同一地址，重复次数本身就是权重


def main_cluster(ips):
    """把样本切成簇，取最大的那一簇当内核 text（模块/vmalloc 在别处）。"""
    cl, cur = [], [ips[0]]
    for a, b in zip(ips, ips[1:]):
        if b - a <= 0x400000:
            cur.append(b)
        else:
            cl.append(cur)
            cur = [b]                        # ★ 必须新建列表，cur.clear() 会清掉刚 append 的
    cl.append(cur)
    return max(cl, key=len)


def default_ctrl():
    return os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        "..", "ne5s-app", "assets", "ctrl.txt")


def compute(ips_path, ctrl_path=None, text=TEXT_DEFAULT, etext=ETEXT_DEFAULT,
            quiet=False, say=print):
    """求 slide。返回 (exit_code, slide_int_or_None)。

    成功 exit_code=0 且 slide_int 非空；证据不足 exit_code=2（绝不猜）。
    """
    win = load_ctrl(ctrl_path or default_ctrl())
    ips = load_ips(ips_path)
    if len(ips) < 50:
        say("NOSLIDE 样本太少 %d" % len(ips))
        return 2, None

    big = main_cluster(ips)
    if not quiet:
        tot = sum(w[1] for w in win)
        say("样本 %d（最大簇 %d, [%x, %x]）；正对照窗口 %d 个合计 %#x 字节"
            % (len(ips), len(big), big[0], big[-1], len(win), tot))

    lo = (big[-1] - etext) // STEP * STEP - STEP * 6
    hi = (big[0] - text) // STEP * STEP + STEP * 6
    res = []
    s = lo
    while s <= hi:
        det = [(nm, sum(1 for a in ips if a0 + s <= a < a0 + s + ln))
               for a0, ln, nm in win]
        res.append((sum(c for _, c in det), s, det))
        s += STEP
    res.sort(key=lambda x: -x[0])

    if not quiet:
        say("扫了 %d 档 2MB slide; top3:" % len(res))
        for score, sd, _ in res[:3]:
            say("  slide=+%x 命中=%d" % (sd, score))

    best = res[0]
    if best[0] < MIN_HITS:
        say("NOSLIDE 正对照太弱（最高只有 %d 个命中）" % best[0])
        return 2, None
    if len(res) > 1 and res[1][0] * 2 >= best[0]:
        say("NOSLIDE 第二名(%d)与第一名(%d)太接近" % (res[1][0], best[0]))
        return 2, None

    say("SLIDE %x" % best[1])
    return 0, best[1]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("ips")
    ap.add_argument("--ctrl", default=default_ctrl())
    ap.add_argument("--text", default=hex(TEXT_DEFAULT))
    ap.add_argument("--etext", default=hex(ETEXT_DEFAULT))
    ap.add_argument("--quiet", action="store_true")
    args = ap.parse_args()
    rc, _ = compute(args.ips, args.ctrl, int(args.text, 16), int(args.etext, 16),
                    quiet=args.quiet)
    return rc


if __name__ == "__main__":
    sys.exit(main())
