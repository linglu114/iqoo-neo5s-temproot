import subprocess, sys, shutil, os

OBJCOPY = r"D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-objcopy.exe"
STRIP   = r"D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe"
TARGET  = b"vermagic=5.4.281-qgki-g00caa393cdd5 SMP preempt mod_unload modversions aarch64"

ko = sys.argv[1]
bak = ko + ".bak"
if not os.path.exists(bak):
    shutil.copy2(ko, bak)
# 从备份出发, 保证可重复执行
shutil.copy2(bak, ko)

tmp = os.path.join(os.path.dirname(ko) or ".", "mi_tmp.bin")
subprocess.run([OBJCOPY, "--dump-section", ".modinfo=" + tmp, ko], check=True)
data = open(tmp, "rb").read()
items = [x for x in data.split(b"\0") if x]
out, found = [], False
for it in items:
    if it.startswith(b"vermagic="):
        out.append(TARGET); found = True
    else:
        out.append(it)
assert found, "no vermagic in .modinfo"
open(tmp, "wb").write(b"\0".join(out) + b"\0")
subprocess.run([OBJCOPY, "--update-section", ".modinfo=" + tmp, ko], check=True)
subprocess.run([STRIP, "--strip-debug", ko], check=True)
os.remove(tmp)
print("done", os.path.getsize(ko))
