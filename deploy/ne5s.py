#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""deploy/ne5s.py —— iQOO Neo5S 临时 root 全流程（纯 Python + adb，不需要 Git Bash）

子命令：
  probe      只读探测设备，输出 key=value（不改设备任何东西）
  setup      投放资产到 /data/local/tmp（两个管理器 APK 只留本机）
  managers   安装 KernelSU-Next / Vector 管理器（自动点掉 vivo 安装确认页）
  stage-a    段 A：采样 → 求 KASLR slide → 打靶 → KSU → 装模块 → zygiskd → 起 injector
  stage-b    段 B：等 injector 落盘 → 判据（只读）
  recover    不重新打靶，重建 Vector 注入（KSU 还在时用）
  reset      清掉 /data/adb 下的模块与 ksud（真·全新），随后重启
  all        一条命令跑完：预检 → 管理器 → 投放 → 段 A → 段 B（含闸门与重试）

用 all 的典型参数：
  python deploy/ne5s.py all                  # 默认最多重试 3 次
  python deploy/ne5s.py all --retry=1        # 只试 1 次
  python deploy/ne5s.py all --reboot         # 先重启一次（确保干净 boot）
  python deploy/ne5s.py all --fresh          # 先清 /data/adb（真·全新，要现有 root）
  python deploy/ne5s.py all --no-probe       # 跳过 probe
  python deploy/ne5s.py all --no-managers    # 不装两个管理器 APK

硬约束（写在代码里，别绕）：
  * 一次开机只能打一枪：/proc/modules 里有 kernelsu 就自动重启后再打，否则必卡死。
  * 不刷写任何分区：只用到 perfips / pr / init_module / /data 下的普通文件。
  * 内核必须 5.4.281-qgki-g00caa393cdd5：ctrl.txt 的符号地址只对它成立。
"""

import argparse
import os
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent          # <root>/deploy
ROOT = HERE.parent
DEV_TMP = "/data/local/tmp"
EXPECT_KERNEL = "5.4.281-qgki-g00caa393cdd5"
# 适用范围写死在这里：本工具只对这**一个型号 + 一个固件**成立。
EXPECT_DEVICE = "PD2154"            # ro.product.device
EXPECT_BUILD = "PD2154_A_9.9.2"     # ro.build.display.id
PKG_KSU = "com.rifsxd.ksunext"
PKG_VEC = "org.matrix.vector.manager"
PKG_SZ = "moe.shizuku.privileged.api"
PKG_TOOLBOX = "com.ne5s.toolbox"

# 资产清单：名字, 是否可执行, 说明
ASSETS = [
    ("perfips", 1, "perf_event_open 采样器（求 KASLR slide）"),
    ("pr", 1, "GhostLock 打靶程序（CVE-2026-43499）"),
    ("absmod", 1, "内核模块加载器（绕过 vermagic/symver 校验）"),
    ("kernelsu_prod.ko", 0, "KernelSU-Next v3.4.2 生产版模块"),
    ("fixuts_dev.ko", 0, "修复 GhostLock 写坏的 uts.sysname（best-effort）"),
    ("post.sh", 0, "段 A 打靶后的回调脚本"),
    ("injector.sh", 0, "延迟注入器（等 nsdaemon → 起 lspd）"),
    ("vector_daemon_nomount.sh", 0, "Vector daemon 启动包装（不 mount tmpfs、先 cd 模块目录）"),
    ("chk3.sh", 0, "只读自检（maps 判据）"),
    ("ctrl.txt", 0, "KASLR 正对照符号表（addr width name）"),
    ("ksud", 1, "KernelSU 用户态（首次部署：ksud module install）"),
    ("meta-overlayfs.zip", 0, "元模块 OverlayFS 1.3.1（首次部署）"),
    ("zygisknext.zip", 0, "Zygisk Next 1.5.3（首次部署）"),
    ("v21.zip", 0, "Vector v2.1，daemon.apk 已换 patched 版（首次部署）"),
    ("ksu-manager.apk", 0, "KernelSU-Next 管理器 APK（装到手机，不推设备）"),
    ("vector-manager.apk", 0, "Vector 管理器 APK（装到手机，不推设备）"),
]
LOCAL_ONLY = {"ksu-manager.apk", "vector-manager.apk"}

LOG_DIR = HERE / ".work"


# ----------------------------------------------------------------------------
# 基础：输出 / 路径 / adb
# ----------------------------------------------------------------------------
def init_io():
    for s in (sys.stdout, sys.stderr):
        try:
            s.reconfigure(encoding="utf-8", errors="replace")
        except Exception:
            pass


def ts():
    return time.strftime("%H:%M:%S")


def say(msg=""):
    print("[%s] %s" % (ts(), msg), flush=True)


def warn(msg):
    print("[%s] WARN  %s" % (ts(), msg), file=sys.stderr, flush=True)


def hr():
    print("-" * 60, flush=True)


def die(msg):
    print("[%s] FATAL %s" % (ts(), msg), file=sys.stderr, flush=True)
    raise SystemExit(1)


def asset_dir():
    env = os.environ.get("ASSET_DIR")
    cands = ([Path(env)] if env else []) + [ROOT / "assets", ROOT / "ne5s-app" / "assets"]
    for c in cands:
        if c.is_dir():
            return c
    return ROOT / "assets"


def asset_path(name):
    return asset_dir() / name


ADB = None
SERIAL = os.environ.get("SERIAL", "")


def pick_adb():
    exe = "adb.exe" if os.name == "nt" else "adb"
    cands = [
        os.environ.get("ADB", ""),
        str(ROOT / "runtime" / "platform-tools" / exe),
        str(ROOT / "deploy" / "runtime" / "platform-tools" / exe),
    ]
    for c in cands:
        if c and Path(c).exists():
            return c
    found = shutil.which("adb")
    if found:
        return found
    return "adb"


def adb(*args, timeout=180, check=False):
    cmd = [ADB] + (["-s", SERIAL] if SERIAL else []) + [str(a) for a in args]
    try:
        p = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8",
                           errors="replace", timeout=timeout)
    except FileNotFoundError:
        die("找不到 adb（用 ADB=<路径> 指定，或把 platform-tools 放进 runtime/）")
    except subprocess.TimeoutExpired:
        die("adb 命令超时 %ss：%s" % (timeout, " ".join(args[:3])))
    if check and p.returncode != 0:
        die("adb %s 失败：%s" % (" ".join(args[:2]), (p.stderr or p.stdout).strip()[:400]))
    return p


def dev_pull(remote, local, timeout=300):
    """把设备文件拉到本地。

    ★ Windows 上的坑：adb 37.x 在**目标文件不存在**时，如果目标路径含非 ASCII
    字符（中文目录名），会报 `cannot create file/directory ...: No such file or
    directory`（它走 ANSI 路径创建文件失败）。先由 Python 建一个空文件占位，adb
    就只是"覆盖写入"，路径编码问题消失。已实测：中文+空格目录下，新文件名 100%
    失败，预先 touch 后 100% 成功。见 docs/07 §4.21。
    """
    local = Path(local)
    local.parent.mkdir(parents=True, exist_ok=True)
    if not local.exists():
        local.touch()
    return adb("pull", remote, str(local), timeout=timeout)


def sh(cmd, timeout=180):
    """设备 shell（非 root）。返回 stdout（已 strip）。"""
    return adb("shell", cmd, timeout=timeout).stdout.replace("\r", "").strip()


def shell_raw(cmd, timeout=180):
    return adb("shell", cmd, timeout=timeout).stdout.replace("\r", "")


def dq(s):
    """给设备 shell 用的单引号转义（包一层 '...'）。"""
    return "'" + s.replace("'", "'\\''") + "'"


def su(cmd, timeout=300):
    """以 root 跑（KSU 的 allow_shell=1 让 shell 域免授权）。"""
    return adb("shell", "su -c " + dq(cmd), timeout=timeout)


def su_out(cmd, timeout=300):
    return su(cmd, timeout=timeout).stdout.replace("\r", "").strip()


# ----------------------------------------------------------------------------
# 设备读取
# ----------------------------------------------------------------------------
def dev_boot_id():
    return sh("cat /proc/sys/kernel/random/boot_id 2>/dev/null")


def dev_count(pattern, path):
    n = sh("grep -c %s %s 2>/dev/null" % (dq(pattern), path)).strip()
    try:
        return int(n)
    except ValueError:
        return 0


def dev_pid_of(name):
    out = sh("pidof %s 2>/dev/null | tr ' ' '\\n' | tail -1" % name)
    return out.strip()


def dev_version(pkg):
    out = sh("dumpsys package %s 2>/dev/null | grep -m1 versionName" % pkg)
    return out.split("versionName=")[-1].strip() if "versionName=" in out else ""


def dev_has_pkg(pkg):
    """以 pm list packages 为准判断包是否还在（uninstall 的返回码在 vivo 上不可靠）。"""
    return ("package:%s" % pkg) in sh("pm list packages %s" % pkg)


def get_state_ok():
    p = adb("get-state", timeout=20)
    return p.returncode == 0 and "device" in (p.stdout or "")


def adb_dev_status():
    """目标设备在 `adb devices` 里的状态：device / unauthorized / offline / none。

    ★ 常见卡点：手机上还没点「允许 USB 调试」时，`adb devices` 显示 `unauthorized`，
    `adb get-state` 直接失败。旧版只会干等 30 秒然后报「没有设备在线」，用户完全
    不知道要去手机上点授权 —— 所以这里把状态单独读出来，翻译成手机上的动作。
    """
    p = adb("devices", timeout=20)
    lines = (p.stdout or "").replace("\r", "").splitlines()[1:]
    want = os.environ.get("SERIAL", "")
    other = None
    for ln in lines:
        parts = ln.split()
        if len(parts) < 2:
            continue
        serial, state = parts[0], parts[1]
        if want and serial == want:
            return state
        if other is None:
            other = state
    return other or "none"


def usb_hint(state):
    """把 adb 的异常状态翻译成「请在手机上做什么」。只打印，不改设备。"""
    if state in ("unauthorized", "authorizing"):
        hr()
        print("[手机] 请在手机上授予 adb 权限（当前 adb 状态：%s）" % state)
        print("   1. 拿起手机，在弹窗里勾「一律允许使用这台计算机进行调试」")
        print("   2. 再点「允许」")
        print("   3. 没看到弹窗：拔插一次数据线，或开发者选项里关掉再打开「USB 调试」")
        hr()
        return True
    if state == "offline":
        hr()
        print("[手机] 手机连着但 adb 状态是 offline —— 拔插一次数据线，或 adb kill-server 后重试")
        hr()
        return True
    if state in ("none", ""):
        hr()
        print("[手机] 没看到手机：检查数据线 / 是否插好 / 开发者选项里的「USB 调试」是否打开")
        hr()
        return True
    return False


def wait_adb(max_s=150):
    t = 0
    hinted = False
    while t < max_s:
        if get_state_ok():
            if t:
                say("adb 已恢复（等了 %ds）" % t)
            return True
        st = adb_dev_status()
        if not hinted and st in ("unauthorized", "authorizing", "offline"):
            hinted = True
            usb_hint(st)
        time.sleep(5)
        t += 5
        if t % 30 == 0:
            warn("adb 还没回来（%ds）—— 打靶后的软重启属正常；若是首次连接请看手机上的授权弹窗" % t)
    return False


def need_device():
    if not wait_adb(30):
        usb_hint(adb_dev_status())
        die("没有设备在线（adb devices 自查，或用 SERIAL=xxx 指定）")
    b = sh("getprop sys.boot_completed")
    if b != "1":
        die("设备还没 boot_completed=1（当前 %r）" % b)


# ----------------------------------------------------------------------------
# 资产
# ----------------------------------------------------------------------------
def check_assets():
    missing = [n for n, _, _ in ASSETS if not asset_path(n).is_file()]
    if missing:
        for m in missing:
            warn("缺资产: %s" % asset_path(m))
        hr()
        print("二进制资产不进 git（体积 + 授权原因），需要先准备好：")
        print("  方式 A：python deploy/ne5s.py fetch    （从 ASSET_URL_BASE 下载，见 README）")
        print("  方式 B：把 16 个资产放进 %s" % asset_dir())
        print("也可以用 ASSET_DIR=<目录> 指向已有的资产目录。")
        hr()
        return False
    return True


# ----------------------------------------------------------------------------
# probe
# ----------------------------------------------------------------------------
def cmd_probe(args):
    need_device()
    exe = pick_adb()
    hr(); say("设备")
    for k, c in [
        ("serial", None),
        ("model", "getprop ro.product.model"),
        ("device", "getprop ro.product.device"),
        ("build", "getprop ro.build.display.id"),
        ("release", "getprop ro.build.version.release"),
        ("sdk", "getprop ro.build.version.sdk"),
        ("kernel", "uname -r"),
        ("boot_id", "cat /proc/sys/kernel/random/boot_id"),
    ]:
        if k == "serial":
            print("serial=%s" % (SERIAL or adb("get-serialno").stdout.strip()))
        else:
            print("%s=%s" % (k, sh(c)))
    hr(); say("安全状态（决定能不能走这条路）")
    for k, c in [
        ("flash_locked", "getprop ro.boot.flash.locked"),
        ("securebootkeyver", "getprop ro.boot.securebootkeyver"),
        ("rpmb_status", "getprop ro.boot.rpmb_status"),
        ("selinux", "getenforce"),
        ("kptr_restrict", "cat /proc/sys/kernel/kptr_restrict"),
        ("perf_event_paranoid", "cat /proc/sys/kernel/perf_event_paranoid"),
    ]:
        print("%s=%s" % (k, sh(c)))
    hr(); say("root / KernelSU")
    print("whoami_uid=%s" % sh("id -u"))
    print("su_uid=%s" % su_out("id -u"))
    ksu_n = dev_count("^kernelsu ", "/proc/modules")
    print("ksu_loaded=%d" % ksu_n)
    for line in shell_raw("grep '^kernelsu ' /proc/modules 2>/dev/null").splitlines():
        print("ksu_module=%s" % line.strip())
    print("modules=%s" % ",".join(x for x in sh("ls /data/adb/modules 2>/dev/null").split("\n") if x))
    print("modules_update=%s" % ",".join(x for x in sh("ls /data/adb/modules_update 2>/dev/null").split("\n") if x))
    hr(); say("Shizuku（只有 App 方案才需要）")
    print("shizuku_pkg=%s" % sh("pm path %s 2>/dev/null | head -1" % PKG_SZ))
    print("shizuku_server_pid=%s" % dev_pid_of("shizuku_server"))
    hr(); say("设备端资产（%s）" % DEV_TMP)
    for n, _, _ in ASSETS:
        sz = sh("stat -c %%s %s/%s 2>/dev/null" % (DEV_TMP, n))
        print("dev_%s=%s" % (n, sz or "MISSING"))
    hr(); say("本 boot 是否已经打过靶（一次开机一枪）")
    print("boot_shot=%s" % ("yes   # KSU 已在内存；要重来请整机重启" if ksu_n > 0 else "no"))
    hr()
    return 0


# ----------------------------------------------------------------------------
# setup
# ----------------------------------------------------------------------------
def push(local, remote):
    p = adb("push", str(local), remote, timeout=300)
    return p.returncode == 0


def cmd_setup(args):
    if not check_assets():
        return 1
    need_device()
    hr(); say("资产目录：%s" % asset_dir()); say("目标：%s" % DEV_TMP)
    pushed = skipped = localonly = 0
    for n, _, _ in ASSETS:
        if n in LOCAL_ONLY:
            print("  - %-20s (仅本地，供 managers 安装，不推送)" % n)
            localonly += 1
            continue
        lp = asset_path(n)
        local_sz = lp.stat().st_size
        dev_sz = sh("stat -c %%s %s/%s 2>/dev/null" % (DEV_TMP, n))
        if dev_sz == str(local_sz):
            print("  = %-20s %8d B (已存在)" % (n, local_sz))
            skipped += 1
            continue
        say("  推送 %s（%d B）" % (n, local_sz))
        if not push(lp, "%s/%s" % (DEV_TMP, n)):
            die("push %s 失败" % n)
        pushed += 1
    # 文件是 shell push 上去的（owner=shell），非 root 也能 chmod；不要用 su（还没 root 时 su 不存在）
    sh("chmod 755 %s/perfips %s/pr %s/absmod %s/ksud" % (DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP))
    sh("chmod 644 %s/post.sh %s/injector.sh %s/chk3.sh %s/ctrl.txt %s/meta-overlayfs.zip %s/zygisknext.zip %s/v21.zip"
       % (DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP))
    sh("chmod 644 %s/vector_daemon_nomount.sh" % DEV_TMP)
    hr(); say("校验（设备端大小）")
    for n, _, _ in ASSETS:
        if n in LOCAL_ONLY:
            continue
        dev_sz = sh("stat -c %%s %s/%s 2>/dev/null" % (DEV_TMP, n))
        local_sz = str(asset_path(n).stat().st_size)
        print("  %s %-20s %8s B" % ("OK " if dev_sz == local_sz else "BAD", n, dev_sz or "0"))
    for line in shell_raw("ls -l %s/perfips %s/pr %s/absmod" % (DEV_TMP, DEV_TMP, DEV_TMP)).splitlines():
        print("  " + line.strip())
    hr(); say("完成：推送 %d 个，跳过 %d 个，仅本地 %d 个" % (pushed, skipped, localonly))
    say("下一步：python deploy/ne5s.py stage-a")
    return 0


# ----------------------------------------------------------------------------
# managers
# ----------------------------------------------------------------------------
def ui_tap_from_xml(xml, text):
    for m in re.finditer(r"<node[^>]*>", xml):
        node = m.group(0)
        if 'text="%s"' % text in node:
            b = re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', node)
            if b:
                x1, y1, x2, y2 = (int(v) for v in b.groups())
                return (x1 + x2) // 2, (y1 + y2) // 2
    return None


def ui_handle_install():
    sh("uiautomator dump /sdcard/ui_auto.xml 2>/dev/null")
    xml = sh("cat /sdcard/ui_auto.xml 2>/dev/null")
    if not xml:
        return
    if "USB 已连接" in xml:
        xy = ui_tap_from_xml(xml, "取消")
        if xy:
            sh("input tap %d %d" % xy)
            say("  已关掉「USB 已连接」弹窗")
    xy = ui_tap_from_xml(xml, "继续安装")
    if xy:
        sh("input tap %d %d" % xy)
        say("  已点「继续安装」")
        return
    xy = ui_tap_from_xml(xml, "安装")
    if xy:
        sh("input tap %d %d" % xy)
        say("  已点「安装」")


def prep_device():
    sh("settings put global verifier_verify_adb_installs 0")
    sh("input keyevent KEYCODE_WAKEUP")
    sh("wm dismiss-keyguard")


def install_one(name, pkg, label, force=False):
    apk = asset_path(name)
    cur = dev_version(pkg)
    if cur and not force:
        print("  = %-24s 已安装 %s（跳过；--force 可重装）" % (label, cur))
        return True
    prep_device()
    for i in range(1, 4):
        say("  安装 %s（第 %d/3 次，%d B）" % (label, i, apk.stat().st_size))
        logf = LOG_DIR / (".install.%d.log" % os.getpid())
        LOG_DIR.mkdir(parents=True, exist_ok=True)
        with open(logf, "wb") as fh:
            proc = subprocess.Popen([ADB] + (["-s", SERIAL] if SERIAL else [])
                                    + ["install", "-r", "-g", str(apk)],
                                    stdout=fh, stderr=subprocess.STDOUT)
        waited = 0
        while proc.poll() is None:
            time.sleep(4)
            waited += 4
            ui_handle_install()
            if waited >= 240:
                warn("  安装 240s 没结束（多半卡在 vivo 安装页），杀掉重试")
                proc.kill()
                break
        proc.wait()
        out = logf.read_text(encoding="utf-8", errors="replace") if logf.exists() else ""
        logf.unlink(missing_ok=True)
        for line in out.strip().splitlines():
            print("    " + line)
        if "Success" in out:
            say("  OK %s 安装成功（%s）" % (label, dev_version(pkg)))
            return True
        if "INSTALL_FAILED_VERSION_DOWNGRADE" in out:
            warn("设备上是更新版本，vivo 不允许直接降级")
            warn("要降级先：adb uninstall %s（会清掉管理器里的设置）" % pkg)
            return False
        if "INSTALL_FAILED_ABORTED" in out or "User rejected" in out:
            warn("被 vivo 安装拦截，点亮屏幕后重试")
            prep_device()
        time.sleep(4)
    return False


def cmd_managers(args):
    force = "--force" in args
    if not check_assets():
        return 1
    need_device()
    hr(); say("安装管理器（KernelSU-Next / Vector）"); say("资产：%s" % asset_dir())
    ok = bad = 0
    if install_one("ksu-manager.apk", PKG_KSU, "KernelSU-Next 管理器", force):
        ok += 1
    else:
        bad += 1
    if install_one("vector-manager.apk", PKG_VEC, "Vector 管理器", force):
        ok += 1
    else:
        bad += 1
    hr(); say("管理器：就绪 %d 个，失败 %d 个" % (ok, bad))
    if bad:
        warn("管理器安装失败不影响 root 与 Vector 注入；可稍后手动 adb install -r <包>/assets/*.apk")
        return 1
    say("下一步：python deploy/ne5s.py stage-a")
    return 0


# ----------------------------------------------------------------------------
# stage-a
# ----------------------------------------------------------------------------
def find_slide(ips_path, ctrl_path):
    sys.path.insert(0, str(HERE))
    import slide as slide_mod
    return slide_mod.compute(str(ips_path), str(ctrl_path), say=lambda m: print("  " + m, flush=True))


def check_scope():
    """硬闸：型号 / 固件 / 内核。三者任一不符就停，不做任何写操作。"""
    device = sh("getprop ro.product.device").strip()
    build = sh("getprop ro.build.display.id").strip()
    krel = sh("uname -r").strip()
    print("device=%s build=%s kernel=%s" % (device, build, krel))
    if device and device != EXPECT_DEVICE:
        die("型号不对（%s，期望 %s）。本工具只对 iQOO Neo5S 成立，不要在其他机器上跑。"
            % (device, EXPECT_DEVICE))
    if krel != EXPECT_KERNEL:
        die("内核不匹配（%s，期望 %s）。ctrl.txt 的符号地址只对这个内核成立。"
            % (krel, EXPECT_KERNEL))
    if build and build != EXPECT_BUILD and os.environ.get("ALLOW_OTHER_BUILD") != "1":
        die("固件不是 %s，而是 %s。本工具只对 PD2154_A_9.9.2 验证过；"
            "确认要在该固件上试，设 ALLOW_OTHER_BUILD=1 再跑。" % (EXPECT_BUILD, build))
    return device, build, krel


def cmd_stage_a(args):
    force = os.environ.get("FORCE") == "1"
    timeout_post = int(os.environ.get("TIMEOUT_POST", "900"))
    need_device()
    hr(); say("前置检查")
    check_scope()
    ksu_n = dev_count("^kernelsu ", "/proc/modules")
    if ksu_n > 0 and not force:
        die("本 boot 已经打过靶（KSU 在 /proc/modules 里）。一次开机一枪：先 adb reboot，或 FORCE=1（不推荐）。")
    need = [n for n, _, _ in ASSETS if n not in LOCAL_ONLY]
    for n in need:
        if not sh("stat -c %%s %s/%s 2>/dev/null" % (DEV_TMP, n)):
            die("设备上缺 %s/%s —— 先跑 python deploy/ne5s.py setup" % (DEV_TMP, n))
    print("perf_event_paranoid=%s" % sh("cat /proc/sys/kernel/perf_event_paranoid"))
    print("kptr_restrict=%s" % sh("cat /proc/sys/kernel/kptr_restrict"))
    print("selinux=%s" % sh("getenforce"))
    LOG_DIR.mkdir(parents=True, exist_ok=True)

    # 1. 采样
    hr(); say("[1/4] perfips 采样（15s 预热 + 173 轮，约 1-2 分钟）")
    sh("rm -f %s/ips.txt; timeout 180 %s/perfips 15 173 > %s/ips.txt 2>/dev/null"
       % (DEV_TMP, DEV_TMP, DEV_TMP), timeout=300)
    lines = sh("wc -l < %s/ips.txt" % DEV_TMP)
    say("采样行数=%s" % (lines or "0"))
    try:
        if int(lines or 0) <= 1000:
            die("采样太少（%s/ips.txt），perf_event_open 可能被拦" % DEV_TMP)
    except ValueError:
        die("采样行数不是数字：%r" % lines)
    ips_local = LOG_DIR / "ips.txt"
    say("拉到本地 %s" % ips_local)
    pp = dev_pull("%s/ips.txt" % DEV_TMP, ips_local)
    if pp.returncode != 0:
        die("pull ips.txt 失败 rc=%s：%s" % (pp.returncode, (pp.stderr or pp.stdout).strip()[:400]))

    # 2. slide
    hr(); say("[2/4] 抽样 + 求 KASLR slide")
    sample = LOG_DIR / "sample.txt"
    with open(ips_local, "r", encoding="utf-8", errors="replace") as fh, \
         open(sample, "w", encoding="utf-8") as out:
        kept = 0
        for idx, line in enumerate(fh, 1):
            if idx % 8 == 0:
                out.write(line)
                kept += 1
                if kept >= 15000:
                    break
    rc, slide = find_slide(sample, asset_path("ctrl.txt"))
    if rc != 0 or slide is None:
        die("求 slide 失败（NOSLIDE 就是证据不足，不要猜；换一次开机重来）")
    slide_hex = "%x" % slide
    say("SLIDE = %s" % slide_hex)

    # 3. 打靶
    hr(); say("[3/4] 打靶（后台跑，随后轮询 post_prod2.out）")
    say("  提示：打靶成功会触发 framework 软重启，adb 可能短暂掉线 30-60s，属正常")
    sh("rm -f %s/post_prod2.out %s/inject_result.txt %s/post_started %s/tick.log; "
       "cp -f %s/pr.log %s/pr.log.prev 2>/dev/null; true"
       % (DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP, DEV_TMP))
    prcmd = ("nohup setsid %s/pr %s hammer hijack shape2 sen victim shell ph2=0 ncopy5 shots=25 "
             "maxr=8 nph=7 rounds=200 wcpu=6 mcpu=0 kids post=%s/post.sh > %s/pr.log 2>&1 < /dev/null &"
             % (DEV_TMP, slide_hex, DEV_TMP, DEV_TMP))
    sh(prcmd)
    say("已下发打靶命令")

    # 4. 轮询
    hr(); say("[4/4] 等 POST-A DONE（最多 %ds）" % timeout_post)
    waited = 0
    done = False
    while waited < timeout_post:
        time.sleep(5)
        waited += 5
        tail_out = sh("tail -6 %s/post_prod2.out 2>/dev/null" % DEV_TMP)
        if "POST-A DONE" in tail_out:
            done = True
            break
        if not tail_out and waited > 20 and not dev_pid_of("pr"):
            say("pr 已退出，但没有 %s/post_prod2.out ⇒ 打靶没拿到 root" % DEV_TMP)
            for line in shell_raw("grep -E 'CapEff|KID>out|SLA|收工|DONE' %s/pr.log 2>/dev/null | tail -10" % DEV_TMP).splitlines():
                print("  " + line.strip())
            die("打靶失败（临时 root 未到手）。本 boot 已用掉一枪 —— adb reboot 后重跑。")
        if waited % 30 == 0:
            last = tail_out.splitlines()[-1] if tail_out.strip() else ""
            say("  t=%ds  %s" % (waited, last))

    hr(); say("post_prod2.out 尾部")
    for line in shell_raw("tail -40 %s/post_prod2.out 2>/dev/null" % DEV_TMP).splitlines():
        print("  " + line.rstrip())
    say("pr.log 尾部（打靶自身输出）")
    for line in shell_raw("tail -15 %s/pr.log 2>/dev/null" % DEV_TMP).splitlines():
        print("  " + line.rstrip())

    hr()
    if not done:
        die("超时没等到 POST-A DONE；看上面 post_prod2.out / pr.log 尾部定位")
    say("段 A 完成（POST-A DONE）")
    if "READY_FOR_B=1" in shell_raw("cat %s/post_prod2.out 2>/dev/null" % DEV_TMP):
        say("READY_FOR_B=1 ⇒ zn-daemon 已 detach，可以 kill zygote 了")
    else:
        say("WARN 没看到 READY_FOR_B=1，仍尝试启动 injector（失败看 post_prod2.out 的 zn_daemon_ppid）")
    say("启动 injector（shell 域，setsid 脱离）")
    sh("rm -f %s/injector.out; nohup setsid sh %s/injector.sh > %s/injector.out 2>&1 < /dev/null & echo started"
       % (DEV_TMP, DEV_TMP, DEV_TMP))
    time.sleep(3)
    say("injector 进程数=%s" % sh("ps -A | grep -c '[i]njector.sh'"))
    say("它会：kill zygote → 等 nsdaemon → 起 lspd → 等 specialize，全程约 1-2 分钟")
    say("下一步：python deploy/ne5s.py stage-b（它会自己等 inject_result.txt）")
    return 0


# ----------------------------------------------------------------------------
# stage-b
# ----------------------------------------------------------------------------
def parse_num(text, key):
    m = re.search(key + r"=(\d+)", text)
    return int(m.group(1)) if m else 0


def cmd_stage_b(args):
    wait_max = int(os.environ.get("WAIT_MAX", "240"))
    need_device()
    hr(); say("段 B：等 injector 写 inject_result.txt（最多 %ds）" % wait_max)
    waited = 0
    size = 0
    while waited < wait_max:
        s = sh("stat -c %%s %s/inject_result.txt 2>/dev/null" % DEV_TMP)
        if s.isdigit() and int(s) > 0:
            size = int(s)
            say("已落盘：%s/inject_result.txt（%d B，等待 %ds）" % (DEV_TMP, size, waited))
            break
        # 快速失败：injector 已收尾（写了 === injector done 或打印过 ABORT:）但没写回执，
        # 说明它中途退出了（例如 zn-daemon 3 轮重试全失败），不必再白等满 wait_max。
        if waited >= 20:
            fin = sh("grep -cE '^(=== injector done|ABORT:)' %s/injector.out 2>/dev/null" % DEV_TMP).strip()
            if fin not in ("", "0"):
                say("injector 已收尾却无 inject_result.txt ⇒ 快速失败")
                break
        time.sleep(5)
        waited += 5
        if waited % 30 == 0:
            say("  t=%ds 还没写（injector 仍在等 nsdaemon / 注入中）" % waited)
    if size == 0:
        hr(); say("injector 日志尾部（判断它卡在哪一步）")
        for line in shell_raw("tail -30 %s/injector.out 2>/dev/null" % DEV_TMP).splitlines():
            print("  " + line.rstrip())
        for line in shell_raw("tail -20 %s/post_prod2.out 2>/dev/null" % DEV_TMP).splitlines():
            print("  " + line.rstrip())
        die("等不到 inject_result.txt。若 injector.out 里有 ABORT: nsdaemon 不在 ⇒ 重跑段 A（需先重启）。")
    hr(); say("自检结果（chk3.sh）")
    dump = sh("cat %s/inject_result.txt" % DEV_TMP)
    for line in dump.splitlines():
        print("  " + line.rstrip())
    ss_so = parse_num(dump, "ss_so")
    ss_libz = parse_num(dump, "ss_libz")
    zy_so = parse_num(dump, "zy_so")
    zy_libz = parse_num(dump, "zy_libz")
    ksu = parse_num(dump, "kernelsu")
    m_enf = re.search(r"enforce=([A-Za-z]+)", dump)
    enf = m_enf.group(1) if m_enf else "?"
    hr(); say("判定")
    print("  kernelsu=%d  enforce=%s   zygote64: so=%d libz=%d   system_server: so=%d libz=%d"
          % (ksu, enf, zy_so, zy_libz, ss_so, ss_libz))
    if enf != "Enforcing":
        warn("FAIL SELinux 不是 Enforcing（当前 %s）⇒ injector 的 [5] 恢复步骤没生效" % enf)
        warn("   处理：adb shell su -c 'setenforce 1' 后重跑 stage-b（只读判据）")
        return 1
    if ss_so >= 3 and ss_libz >= 3:
        say("OK 成功：zygisk 已注入 zygote，Vector 已注入 system_server")
        say("   去管理器确认：Vector「已激活 2.1 (3073) · API 101」")
        return 0
    if zy_so < 3:
        warn("FAIL zygote64 里没有 zygisk_vector/zygisk ⇒ zygiskd 没起来或没连上")
        warn("   处理：整机重启后重跑段 A（一次开机一枪）")
    else:
        warn("FAIL zygote 有 zygisk，但 system_server 没有 ⇒ lspd 没抢到 serial / 二次重启没发生")
        warn("   处理：先跑 python deploy/ne5s.py stage-a（需重启）；或 recover")
    return 1


# ----------------------------------------------------------------------------
# recover
# ----------------------------------------------------------------------------
def cmd_recover(args):
    need_device()
    if dev_count("^kernelsu ", "/proc/modules") < 1:
        die("本 boot 没有 kernelsu —— 还没提权，先跑 stage-a")
    say("投放设备端脚本")
    # 只推 recover.sh：它自己负责停旧实例 + 重建 zn-daemon（ksu 域）。
    # 旧版这里还先跑一遍 dev/daemon-start.sh，等于「刚起的 zn-daemon 立刻被 recover kill 掉」，
    # 触发 Zygisk Next 自保护（dmesg: last failure detected, abort!），zn 永远起不来（2026-12-03 实测）。
    src = HERE / "dev/recover.sh"
    if not src.is_file():
        die("缺 %s" % src)
    if not push(src, "%s/recover.sh" % DEV_TMP):
        die("push recover.sh 失败")
    if not push(asset_path("injector.sh"), "%s/injector.sh" % DEV_TMP):
        die("push injector.sh 失败")
    if not push(asset_path("vector_daemon_nomount.sh"), "%s/vector_daemon_nomount.sh" % DEV_TMP):
        die("push vector_daemon_nomount.sh 失败")
    say("清旧回执 + 起 recover（内含 zn-daemon 重建；adb 会掉 20-60s）")
    # recover.sh 里 injector 只在最后写 inject_result.txt；不删旧文件会把上一轮的
    # ss_so/ss_libz 当成这一轮的成功判据（2026-12-03 实测踩到）。
    sh("rm -f %s/inject_result.txt" % DEV_TMP)
    su("sh %s/recover.sh" % DEV_TMP)
    wait_adb(180) or die("adb 没回来")
    say("等 injector 落盘（最长 240s）")
    waited = 0
    size = 0
    while waited < 240:
        s = sh("stat -c %%s %s/inject_result.txt 2>/dev/null" % DEV_TMP)
        if s.isdigit() and int(s) > 0:
            size = int(s)
            break
        time.sleep(5)
        waited += 5
    if size == 0:
        warn("inject_result.txt 没出现，看 %s/injector.out" % DEV_TMP)
        for line in shell_raw("tail -12 %s/recover.out" % DEV_TMP).splitlines():
            print("  R| " + line.rstrip())
        for line in shell_raw("tail -30 %s/injector.out" % DEV_TMP).splitlines():
            print("  " + line.rstrip())
        return 1
    say("自检结果")
    dump = sh("cat %s/inject_result.txt" % DEV_TMP)
    for line in dump.splitlines():
        print("  " + line.rstrip())
    ss_so, ss_libz = parse_num(dump, "ss_so"), parse_num(dump, "ss_libz")
    m_enf = re.search(r"enforce=([A-Za-z]+)", dump)
    enf = m_enf.group(1) if m_enf else "unknown"
    hr()
    if ss_so >= 3 and ss_libz >= 3 and enf == "Enforcing":
        say("恢复成功：system_server 已加载 zygisk_vector so（ss_so=%d ss_libz=%d enforce=%s）"
            % (ss_so, ss_libz, enf))
        say("打开 Vector 管理器确认显示「已激活 2.1 (3073)」")
        return 0
    warn("恢复失败：enforce=%s ss_so=%d ss_libz=%d（期望 Enforcing 且 ss_so/ss_libz >=3）"
         % (enf, ss_so, ss_libz))
    if enf != "Enforcing":
        warn("   处理：adb shell su -c 'setenforce 1' 后重跑 recover（只读判据）")
    warn("再跑一次本命令；连续两次失败建议整机重启后重跑 stage-a")
    return 1


# ----------------------------------------------------------------------------
# reset / reboot
# ----------------------------------------------------------------------------
def reboot_and_wait():
    say("重启设备…")
    adb("reboot", timeout=30)
    time.sleep(8)
    t = 0
    while t < 180:
        if get_state_ok() and sh("getprop sys.boot_completed") == "1":
            say("boot 完成（等了 %ds，boot_id=%s）" % (t, dev_boot_id()))
            time.sleep(8)
            return
        time.sleep(5)
        t += 5
        if t % 60 == 0:
            warn("等设备起来中（%ds）" % t)
    hr()
    warn("重启后 180s 设备没回来 —— 大概率是真卡死（USB 整条掉线）")
    warn("请长按电源键 10 秒强制重启，然后重跑本命令")
    hr()
    raise SystemExit(2)


def cmd_reset(args):
    """真·全新：清 /data/adb 下所有模块与 ksud，清 /data/local/tmp，然后重启。"""
    need_device()
    say("banner: 清空 /data/adb（需要当前有 root）")
    # 判据必须看 su 是否真的能跑：kernelsu 出现在 /proc/modules 不等于 su 立即可用，
    # 而 su 不可用时 rm 会静默失败、回读也是空串（会被误读成「目录空」）。
    rooted = (su_out("id -u").strip() == "0")
    if not rooted:
        warn("当前 boot su 不可用（没打靶或 ksud 已被删）—— 只能清 /data/local/tmp")
        warn("/data/adb 需要先打一枪再清；本次不做任何 /data/adb 宣称")
        sh("rm -rf %s/*" % DEV_TMP)
        say("已清空 %s" % DEV_TMP)
    else:
        su("rm -rf /data/adb/modules /data/adb/modules_update /data/adb/lspd /data/adb/zygisksu "
           "/data/adb/metamodule /data/adb/service.d /data/adb/post-fs-data.d /data/adb/ksu")
        su("rm -f /data/adb/ksud")
        left = su_out("ls -A /data/adb 2>/dev/null | tr '\n' ' '").strip()
        if su_out("id -u").strip() != "0":
            warn("/data/adb 已 rm，但回读时 su 失效（ksud 被删导致）—— 以重启后为准")
        else:
            say("已清空 /data/adb（剩余条目：%s）" % (left if left else "无"))
        sh("rm -rf %s/*" % DEV_TMP)
        say("已清空 %s" % DEV_TMP)
    if "--keep-apps" not in args:
        for pkg in (PKG_TOOLBOX, PKG_SZ, PKG_KSU, PKG_VEC):
            p = adb("uninstall", pkg, timeout=120)
            say("uninstall %s -> %s" % (pkg, (p.stdout or p.stderr).strip()))
        # vivo 上偶发 uninstall 返回 Failure 但包已消失（DELETE_FAILED_INTERNAL_ERROR），
        # 以 pm list packages 的实际结果为准，别被那行 Failure 骗。
        leftovers = [p for p in (PKG_TOOLBOX, PKG_SZ, PKG_KSU, PKG_VEC) if dev_has_pkg(p)]
        if leftovers:
            warn("这些包还在：%s" % " ".join(leftovers))
        else:
            say("四个 App 均已不在（以 pm list packages 为准）")
    reboot_and_wait()
    say("当前：boot_id=%s kernelsu=%d selinux=%s"
        % (dev_boot_id(), dev_count("^kernelsu ", "/proc/modules"), sh("getenforce")))
    return 0


# ----------------------------------------------------------------------------
# all
# ----------------------------------------------------------------------------
class Tee:
    def __init__(self, path):
        path.parent.mkdir(parents=True, exist_ok=True)
        self.fh = open(path, "w", encoding="utf-8")

    def __call__(self, text):
        print(text, flush=True)
        self.fh.write(text + "\n")
        self.fh.flush()

    def close(self):
        self.fh.close()


def cmd_all(args):
    retry = 3
    force_reboot = False
    fresh = False
    skip_probe = os.environ.get("SKIP_PROBE") == "1"
    managers = True
    for a in args:
        if a.startswith("--retry="):
            retry = int(a.split("=", 1)[1])
        elif a == "--reboot":
            force_reboot = True
        elif a == "--fresh":
            fresh = True
        elif a == "--no-probe":
            skip_probe = True
        elif a == "--no-managers":
            managers = False
        else:
            die("未知参数: %s（--help 看用法）" % a)

    run_dir = LOG_DIR / ("run_" + time.strftime("%Y%m%d-%H%M%S"))
    run_dir.mkdir(parents=True, exist_ok=True)

    def run_step(name, fn, step_args):
        log = run_dir / (name + ".log")
        tee = Tee(log)
        old_out, old_err = sys.stdout, sys.stderr
        sys.stdout = _TeeWriter(tee, old_out)
        sys.stderr = _TeeWriter(tee, old_err)
        try:
            return fn(step_args) == 0
        except SystemExit as e:
            return e.code == 0
        finally:
            sys.stdout, sys.stderr = old_out, old_err
            tee.close()

    hr(); say("iQOO Neo5S 临时 root + KernelSU + Vector —— 全流程")
    say("硬约束：只利用漏洞，不刷写任何分区；临时 root 重启即失效")
    say("参数：retry=%d reboot=%s fresh=%s managers=%s" % (retry, force_reboot, fresh, managers))
    hr()
    if not check_assets():
        die("资产不全 —— 先跑 python deploy/ne5s.py fetch，或把资产放进 %s" % asset_dir())
    need_device()

    if not skip_probe:
        run_step("00-probe", cmd_probe, [])
        say("00-probe 输出已存 %s" % (run_dir / "00-probe.log"))

    hr(); say("预检")
    check_scope()
    pep = sh("cat /proc/sys/kernel/perf_event_paranoid")
    say("perf_event_paranoid=%s" % (pep or "?"))
    if pep != "-1":
        warn("perf_event_paranoid 不是 -1，perfips 可能采集不到足够样本")
    say("资产齐全（%s）" % asset_dir())
    say("boot_id=%s" % dev_boot_id())
    say("kernelsu=%d" % dev_count("^kernelsu ", "/proc/modules"))
    say("日志目录：%s" % run_dir)

    if fresh:
        if dev_count("^kernelsu ", "/proc/modules") > 0:
            say("--fresh：清掉 /data/adb 下的模块与 ksud")
            su("rm -rf /data/adb/modules /data/adb/modules_update /data/adb/ksud /data/adb/ksu "
               "/data/adb/lspd /data/adb/zygisksu /data/adb/metamodule /data/adb/service.d /data/adb/post-fs-data.d")
            sh("rm -rf %s/*" % DEV_TMP)
            say("已清空；重启后从零开始")
            reboot_and_wait()
        else:
            warn("--fresh 需要当前有 root（kernelsu 未加载）；跳过清理，按已有模块继续")

    if dev_count("^kernelsu ", "/proc/modules") > 0:
        warn("本 boot 已经打过一枪（/proc/modules 有 kernelsu）")
        warn("同 boot 二次打靶会卡死（punch 只对首次有效），自动重启后重来")
        reboot_and_wait()
    elif force_reboot:
        say("--reboot 指定先重启")
        reboot_and_wait()

    if managers:
        hr(); say("步骤 0/4：安装管理器（KernelSU-Next / Vector）")
        if not run_step("05-managers", cmd_managers, []):
            warn("管理器未全部装好 —— 不影响 root 与 Vector 注入，流程继续")
            warn("稍后可单独重跑：python deploy/ne5s.py managers")
        wait_adb(60)

    attempt = 1
    while attempt <= retry:
        hr(); say("第 %d/%d 次尝试（%s）" % (attempt, retry, ts())); hr()
        say("步骤 1/4：投放资产")
        if not run_step("01-setup", cmd_setup, []):
            warn("投放失败")
            break
        wait_adb(120) or die("投放后 adb 掉了")

        hr(); say("步骤 2/4：段 A（打靶 → KSU → 模块 → zygiskd → injector → kill zygote）")
        if not run_step("02-stage-a", cmd_stage_a, []):
            warn("段 A 失败（第 %d 次）" % attempt)
            if not get_state_ok():
                warn("adb 也不在了，无法自动重试")
                hr(); warn("请长按电源键 10 秒强制重启，然后重跑：python deploy/ne5s.py all --retry=%d" % retry); hr()
                raise SystemExit(2)
            if attempt == retry:
                break
            reboot_and_wait()
            attempt += 1
            continue

        hr(); say("等 adb 从软重启里恢复")
        wait_adb(180) or warn("adb 还没回来，继续试段 B（它自己会重试）")

        hr(); say("步骤 3/4：段 B（等 injector 落盘 → 判据）")
        if run_step("03-stage-b", cmd_stage_b, []):
            hr()
            say("全流程成功：临时 root + KernelSU + Vector 已就绪（第 %d 次尝试）" % attempt)
            say("   管理器：%s / %s" % (dev_version(PKG_KSU) or "未装", dev_version(PKG_VEC) or "未装"))
            say("   KernelSU-Next「工作中 · LKM (GKI1) · v3.4.2」；Vector「已激活 2.1 (3073)」")
            say("   日志：%s" % run_dir)
            hr()
            return 0

        warn("段 B 判定失败（第 %d 次）" % attempt)
        if attempt == retry:
            break
        reboot_and_wait()
        attempt += 1

    hr()
    warn("重试 %d 次仍未成功 —— 看 %s 下的日志" % (retry, run_dir))
    warn("  02-stage-a.log：打靶与段 A 明细")
    warn("  03-stage-b.log：注入判据")
    warn("  常见：SLA 安全闸不开火（重跑即可）；zn_procs=0 看 .abort_msg；ss_so=0 看 injector.out")
    hr()
    return 1


class _TeeWriter:
    def __init__(self, tee, real):
        self.tee = tee
        self.real = real

    def write(self, s):
        if s:
            self.real.write(s)
            self.tee.fh.write(s)
            self.tee.fh.flush()
        return len(s)

    def flush(self):
        self.real.flush()

    def isatty(self):
        return False


# ----------------------------------------------------------------------------
# fetch（可选：从 ASSET_URL_BASE 下载资产）
# ----------------------------------------------------------------------------
def cmd_fetch(args):
    """按 assets.manifest 取回资产（需要 urllib；没有网络时改用 U 盘拷贝）。"""
    import hashlib
    import urllib.request

    base = os.environ.get("ASSET_URL_BASE", "").rstrip("/")
    src = os.environ.get("NEO5S_ASSET_SRC", "")
    manifest = HERE / "assets.manifest"
    if not manifest.is_file():
        die("缺 %s" % manifest)
    want = []
    for line in manifest.read_text(encoding="utf-8").splitlines():
        parts = line.split()
        if len(parts) >= 3:
            want.append((parts[0], int(parts[1]), parts[2]))
    adir = asset_dir(); adir.mkdir(parents=True, exist_ok=True)
    got = had = bad = 0
    for sha, size, name in want:
        dst = adir / name
        if dst.is_file() and dst.stat().st_size == size:
            h = hashlib.sha256(dst.read_bytes()).hexdigest()
            if h == sha:
                print("  = %-22s 已存在" % name); had += 1; continue
        srcp = Path(src) / name if src else None
        if srcp and srcp.is_file():
            shutil.copy2(srcp, dst)
        elif base:
            url = base + "/" + name
            print("  下载 %s" % url)
            try:
                with urllib.request.urlopen(url, timeout=120) as r, open(dst, "wb") as fh:
                    shutil.copyfileobj(r, fh)
            except Exception as e:
                warn("  下载失败 %s: %s" % (url, e)); bad += 1; continue
        else:
            warn("  缺 %s（设 NEO5S_ASSET_SRC=<目录> 或 ASSET_URL_BASE=<url>）" % name); bad += 1; continue
        h = hashlib.sha256(dst.read_bytes()).hexdigest()
        if h != sha:
            warn("  %s sha256 不匹配，已删除" % name); dst.unlink(missing_ok=True); bad += 1; continue
        got += 1
    hr(); say("资产：新取 %d，已存在 %d，失败 %d" % (got, had, bad))
    return 0 if bad == 0 else 1


# ----------------------------------------------------------------------------
# main
# ----------------------------------------------------------------------------
USAGE = """用法: python deploy/ne5s.py <子命令> [参数]

子命令:
  probe      只读探测（不改设备）
  setup      投放资产到 /data/local/tmp
  managers   安装两个管理器 APK（--force 重装）
  stage-a    段 A：打靶 + KSU + 模块 + zygiskd + injector
  stage-b    段 B：等落盘 + 判据
  recover    不重新打靶，重建注入
  reset      清空 /data/adb 与 App 后重启（--keep-apps 保留 App）
  fetch      按 assets.manifest 取回资产（NEO5S_ASSET_SRC / ASSET_URL_BASE）
  all        全流程（--retry=N --reboot --fresh --no-probe --no-managers）

环境变量: ADB / SERIAL / ASSET_DIR / WAIT_MAX / TIMEOUT_POST
"""


def main(argv):
    init_io()
    global ADB
    ADB = pick_adb()
    if len(argv) < 2 or argv[1] in ("-h", "--help", "help"):
        print(USAGE)
        return 0
    # 省事：`activate.py --retry=1` 等价于 `activate.py all --retry=1`
    if argv[1].startswith("-"):
        argv = [argv[0], "all"] + argv[1:]
    cmd, rest = argv[1], argv[2:]
    table = {
        "probe": cmd_probe,
        "setup": cmd_setup,
        "managers": cmd_managers,
        "stage-a": cmd_stage_a,
        "stage-b": cmd_stage_b,
        "recover": cmd_recover,
        "reset": cmd_reset,
        "fetch": cmd_fetch,
        "all": cmd_all,
    }
    if cmd not in table:
        die("未知子命令 %s（--help 看用法）" % cmd)
    return table[cmd](rest)


if __name__ == "__main__":
    sys.exit(main(sys.argv))
