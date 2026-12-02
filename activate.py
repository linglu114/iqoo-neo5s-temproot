#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""activate.py —— 包根一键入口：python activate.py [子命令] [参数]

不带参数 = all（跑完整流程）。等价于 python deploy/ne5s.py all。

为什么还要这一层：包根放一个 activate.py 之后，
  * Python 化（方案 B）下 activate.cmd / activate.ps1 只要找到 python 就能拉起；
  * 使用者也能直接 python activate.py --retry=1。
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DEPLOY = ROOT / "deploy"
if not (DEPLOY / "ne5s.py").is_file():
    print("[FATAL] 找不到 %s" % (DEPLOY / "ne5s.py"), file=sys.stderr)
    print("        请把 activate.py 放在包根（和 deploy/、assets/ 同级）", file=sys.stderr)
    raise SystemExit(1)

sys.path.insert(0, str(DEPLOY))
import ne5s  # noqa: E402

if __name__ == "__main__":
    argv = sys.argv[1:]
    if not argv:
        argv = ["all"]
    raise SystemExit(ne5s.main(["activate.py"] + argv))
