import subprocess, re, sys
NM = r"D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-nm.exe"
ELF = r"D:/Data/Work/Project/IQOO-Neo5S/ghostlock/ota/neo5s.elf"
KO  = r"D:/Data/Work/Project/IQOO-Neo5S/ksu-build/kernelsu_54.ko"

env = {"MSYS_NO_PATHCONV": "1"}
r = subprocess.run([NM, ELF], capture_output=True, env=env)
txt = r.stdout.decode("utf-8", "replace")
exported = set()
for line in txt.splitlines():
    parts = line.split()
    if len(parts) >= 3 and parts[1] in ("R", "D", "T", "r", "d", "t", "B", "b", "W", "w", "A"):
        name = parts[2]
        if name.startswith("__ksymtab_"):
            exported.add(name[len("__ksymtab_"):])
        elif name.startswith("__ksymtab_gpl_"):
            exported.add(name[len("__ksymtab_gpl_"):])
        elif name.startswith("__kstrtab_"):
            pass
print("exported count(from ksymtab syms):", len(exported))

rk = subprocess.run([NM, "-u", KO], capture_output=True, env=env)
undef = []
for line in rk.stdout.decode("utf-8","replace").splitlines():
    parts = line.split()
    if len(parts) >= 2:
        undef.append(parts[1])
undef = [u for u in undef if u not in ("__crc_", "VFS_internal_I_am_really_a_filesystem_and_am_NOT_a_driver")]
print("undefined in ko:", len(undef))
missing = [u for u in undef if u not in exported]
print("MISSING (not exported by kernel):", len(missing))
for m in missing[:80]:
    print("  MISS", m)
