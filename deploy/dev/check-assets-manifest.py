#!/usr/bin/env python3
"""校验 ne5s-app/assets/ 与 deploy/assets.manifest 是否一致（sha256 + size）。

用法：
    python deploy/dev/check-assets-manifest.py            # 以仓库根为基准
    python deploy/dev/check-assets-manifest.py --root DIR  # 指定资产目录

退出码：0 = 全部一致；1 = 有缺失或哈希/尺寸不符。
发布前建议与 deploy/dev/check-skill.sh 一起跑。
"""
import argparse
import hashlib
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=os.path.join(ROOT, "ne5s-app", "assets"))
    ap.add_argument("--manifest", default=os.path.join(ROOT, "deploy", "assets.manifest"))
    args = ap.parse_args()

    bad, n = [], 0
    with open(args.manifest, encoding="utf-8") as f:
        for line in f:
            p = line.split()
            if len(p) < 3:
                continue
            want_hash, want_size, name = p[0], int(p[1]), p[2]
            n += 1
            fp = os.path.join(args.root, name)
            if not os.path.isfile(fp):
                bad.append(("MISSING", name))
                continue
            got = sha256(fp)
            got_size = os.path.getsize(fp)
            if got != want_hash or got_size != want_size:
                bad.append(("BAD", name, got_hash_short(got), got_size))

    print("checked=%d bad=%d" % (n, len(bad)))
    for item in bad:
        print("  " + " ".join(str(x) for x in item))
    if bad:
        print("ASSETS_MISMATCH")
        return 1
    print("ASSETS_OK")
    return 0


def got_hash_short(h):
    return h[:12]


if __name__ == "__main__":
    sys.exit(main())
