#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""deploy/dev/fetch-runtime.py —— 准备 deploy/runtime（自带 Python / adb / 驱动兜底）

为什么需要它：deploy/runtime 里全是二进制（Python 10.6 MB、adb 8.9 MB、驱动 5 MB），
不进 git。任何要打 Release 包的人先跑一次本脚本。

用法：
    python deploy/dev/fetch-runtime.py
    python deploy/dev/fetch-runtime.py --adb-dir "D:/Data/SDK/Android/platform-tools"
    python deploy/dev/fetch-runtime.py --driver-src "D:/.../both_adb_infs"

它会做三件事：
  1. 下载 python-3.12.10-embed-amd64.zip 解到 deploy/runtime/python，并把 _pth 补上
     ..\\..\\deploy 与 ..\\..\\（仓库布局下第二项正好是 deploy/，包内布局两项都成立）
  2. 拷 adb.exe + AdbWinApi.dll + AdbWinUsbApi.dll 到 deploy/runtime/platform-tools
  3. 拷 vivo 官方 ADB 驱动子集到 deploy/runtime/drivers/adb（找不到就跳过并提示）
  最后写 deploy/runtime/README.txt。

驱动来源（官方）：vivo 降级工具解包目录里的 vivo_usb_driver.exe（Inno Setup，19 MB），
用 innoextract 解出 app/SmartPhoneDriver/WindowsNew/both_adb_infs/ 即可。
"""
import argparse
import os
import shutil
import sys
import urllib.request
import zipfile
from pathlib import Path

PY_URL = "https://www.python.org/ftp/python/3.12.10/python-3.12.10-embed-amd64.zip"
PY_VER = "3.12.10"

REPO = Path(__file__).resolve().parents[2]          # <repo>
RT = REPO / "deploy" / "runtime"

ADB_FILES = ["adb.exe", "AdbWinApi.dll", "AdbWinUsbApi.dll"]
DRIVER_FILES = ["android_winusb.inf", "androidwinusb86.cat", "androidwinusba64.cat"]
DRIVER_DLLS = ["WdfCoInstaller01009.dll", "winusbcoinstaller2.dll", "WUDFUpdate_01009.dll"]


def say(m):
    print(m, flush=True)


def download(url, dst):
    say("下载 %s" % url)
    req = urllib.request.Request(url, headers={"User-Agent": "ne5s-fetch-runtime/1.0"})
    with urllib.request.urlopen(req, timeout=180) as r, open(dst, "wb") as fh:
        shutil.copyfileobj(r, fh)
    say("  -> %s (%d B)" % (dst, dst.stat().st_size))


def setup_python(force=False):
    py = RT / "python" / "python.exe"
    if py.is_file() and not force:
        say("python 已存在：%s（--force 重新下载）" % py)
    else:
        RT.mkdir(parents=True, exist_ok=True)
        z = RT / "py.zip"
        download(PY_URL, z)
        target = RT / "python"
        if target.exists():
            shutil.rmtree(target)
        with zipfile.ZipFile(z) as zf:
            zf.extractall(target)
        z.unlink()
        say("已解压到 %s" % target)
    pth = RT / "python" / ("python%d%d._pth" % tuple(int(x) for x in PY_VER.split(".")[:2]))
    if not pth.is_file():
        cands = list((RT / "python").glob("python*._pth"))
        if not cands:
            raise SystemExit("找不到 python._pth，解压可能不完整")
        pth = cands[0]
    text = pth.read_text(encoding="utf-8")
    if "..\\..\\deploy" not in text:
        text = text.replace("python312.zip", "python312.zip\n..\\..\\deploy\n..\\..\\", 1)
        pth.write_text(text, encoding="utf-8")
        say("已补 %s" % pth.name)


def find_adb_dir(explicit):
    cands = [explicit, os.environ.get("ANDROID_SDK_ROOT", ""), os.environ.get("ANDROID_HOME", "")]
    cands = [Path(c) / "platform-tools" for c in cands if c]
    cands += [Path("D:/Data/SDK/Android/platform-tools"),
              Path(os.environ.get("LOCALAPPDATA", "")) / "Android" / "Sdk" / "platform-tools"]
    found = shutil.which("adb")
    if found:
        cands.append(Path(found).parent)
    for c in cands:
        if (c / "adb.exe").is_file():
            return c
    return None


def setup_adb(explicit):
    dst = RT / "platform-tools"
    src = find_adb_dir(explicit)
    if not src:
        raise SystemExit("找不到 platform-tools：用 --adb-dir 指定（需含 adb.exe）")
    dst.mkdir(parents=True, exist_ok=True)
    for f in ADB_FILES:
        s = src / f
        if not s.is_file():
            raise SystemExit("缺 %s（platform-tools 不完全）" % s)
        shutil.copy2(s, dst / f)
    say("adb 已就位：%s（来自 %s）" % (dst, src))


def find_driver_src(explicit):
    cands = []
    if explicit:
        cands.append(Path(explicit))
    cands += [REPO / "vivo-downgrade" / "tools" / "dre" / "app" / "SmartPhoneDriver" / "WindowsNew" / "both_adb_infs",
              REPO / "deploy" / "runtime" / "drivers" / "adb"]
    for c in cands:
        if (c / "android_winusb.inf").is_file() and (c / "amd64" / "winusbcoinstaller2.dll").is_file():
            return c
    return None


def find_driver_exe(explicit):
    cands = []
    if explicit:
        cands.append(Path(explicit))
    cands += [REPO / "vivo-downgrade" / "extracted" / "vivo_usb_driver.exe"]
    for c in cands:
        if c.is_file() and c.stat().st_size > 10 * 1024 * 1024:
            return c
    return None


def setup_driver_exe(explicit):
    """vivo 官方 USB 驱动安装包整包（18.9 MB，含 ADB / fastboot / 9008 / MTK / 三星）。"""
    src = find_driver_exe(explicit)
    if not src:
        say("跳过官方驱动安装包：没找到 vivo_usb_driver.exe（--driver-exe 指定）")
        return
    dst = RT / "drivers" / "vivo_usb_driver_2022.exe"
    shutil.copy2(src, dst)
    say("官方驱动安装包已就位：%s（%.1f MB）" % (dst, dst.stat().st_size / 1048576))


def setup_drivers(explicit):
    src = find_driver_src(explicit)
    if not src:
        say("跳过驱动：没找到 android_winusb.inf 源目录（--driver-src 指定）")
        say("  提取方法：innoextract -s -e -d dre vivo_usb_driver.exe")
        say("           在 dre/app/SmartPhoneDriver/WindowsNew/both_adb_infs/")
        return
    dst = RT / "drivers" / "adb"
    (dst / "amd64").mkdir(parents=True, exist_ok=True)
    for f in DRIVER_FILES:
        shutil.copy2(src / f, dst / f)
    for f in DRIVER_DLLS:
        shutil.copy2(src / "amd64" / f, dst / "amd64" / f)
    tpl = REPO / "deploy" / "dev" / "install-driver.cmd"          # 模板，不入 runtime（否则自己拷自己）
    tgt = dst.parent / "install-driver.cmd"
    if tpl.is_file() and tpl.resolve() != tgt.resolve():
        shutil.copy2(tpl, tgt)
    say("驱动已就位：%s（来自 %s）" % (dst, src))


def write_readme():
    (RT / "README.txt").write_text(
        "deploy/runtime —— 自带运行时（二进制，不进 git）\n\n"
        "  python/          Python %s embeddable amd64（python.org 官方包）\n"
        "  platform-tools/  adb.exe + AdbWinApi.dll + AdbWinUsbApi.dll\n"
        "  drivers/adb/     从 vivo 官方 USB 驱动包提取的精简 ADB 驱动（vivo 签名，约 5 MB）\n"
        "  drivers/vivo_usb_driver_2022.exe  vivo 官方 USB 驱动安装包整包（18.9 MB，2022-07-11）\n\n"
        "重建：python deploy/dev/fetch-runtime.py [--adb-dir DIR] [--driver-src DIR] [--driver-exe FILE]\n"
        "\n驱动到底要不要装（实测结论，别猜）：\n"
        "  * Win10/11 + 本机 iQOO Neo5S：不用装。系统 inbox 的 winusb.inf 已含\n"
        "    USB\\Class_ff&SubClass_42&Prot_01 绑定，手机 ADB 接口实测就是绑在它上面。\n"
        "  * 官方包里的 android_winusb.inf 只覆盖 VID_2D95 的 PID 6001/6003/6005/6007/6009/\n"
        "    600B/600D/6FFB，**不含本机的 6013** —— 所以它对本机 ADB 也没用。\n"
        "  * 它真正有用的是：老系统（Win7/8）、驱动被改坏、以及 Qualcomm 9008（qcser.inf 含\n"
        "    PID_9008）与 fastboot / MTK。要装整包就双击 drivers\\vivo_usb_driver_2022.exe。\n"
        "  * 精简的 drivers\\adb 只适合「确定是 vivo 老机型 ADB 认不到」时手动 pnputil。\n" % PY_VER,
        encoding="utf-8")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--adb-dir", default=None)
    ap.add_argument("--driver-src", default=None)
    ap.add_argument("--driver-exe", default=None)
    ap.add_argument("--force", action="store_true")
    a = ap.parse_args()
    RT.mkdir(parents=True, exist_ok=True)
    setup_python(a.force)
    setup_adb(a.adb_dir)
    setup_drivers(a.driver_src)
    setup_driver_exe(a.driver_exe)
    write_readme()
    say("RUNTIME_OK  %s" % RT)


if __name__ == "__main__":
    sys.exit(main())
