import subprocess, sys, os, shutil
W = r"D:/Data/Work/Project/IQOO-Neo5S"
KO = W + "/ksu-build/kernelsu_54.ko"
OBJCOPY = r"D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-objcopy.exe"
STRIP   = r"D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe"
TMP = W + "/ghostlock/mi_new.bin"

env = dict(os.environ); env["MSYS_NO_PATHCONV"] = "1"
subprocess.run([OBJCOPY, "--dump-section", ".modinfo=" + TMP, KO], check=True, env=env)
data = open(TMP, "rb").read()
items = [x for x in data.split(b"\x00") if x]
out = [x for x in items if not x.startswith(b"import_ns=")]
print("before", len(items), "after", len(out))
for x in out: print("  ", x.decode("utf-8", "replace"))
new = b"\x00".join(out) + b"\x00"
open(TMP, "wb").write(new)
subprocess.run([OBJCOPY, "--update-section", ".modinfo=" + TMP, KO], check=True, env=env)
subprocess.run([STRIP, "--strip-debug", KO], check=True, env=env)
print("size", os.path.getsize(KO))
