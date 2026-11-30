import subprocess
NM = r"D:/DevEnv/SDKs/Android/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-nm.exe"
ELF = r"D:/Data/Work/Project/IQOO-Neo5S/ghostlock/ota/neo5s.elf"
env = {"MSYS_NO_PATHCONV": "1"}
r = subprocess.run([NM, ELF], capture_output=True, env=env)
txt = r.stdout.decode("utf-8", "replace")
exp = set()
for line in txt.splitlines():
    p = line.split()
    if len(p) >= 3:
        n = p[2]
        for pre in ("__ksymtab_", "__ksymtab_gpl_"):
            if n.startswith(pre):
                exp.add(n[len(pre):])
for s in ["register_kprobe","unregister_kprobe","kallsyms_lookup","kallsyms_lookup_name",
          "kallsyms_on_each_symbol","kallsyms_on_each_match_symbol","kprobe_on_func_entry",
          "kallsyms_show_value","sprint_symbol","__symbol_get","symbol_get","kallsyms_offsets",
          "kallsyms_num_syms","kallsyms_addresses","kallsyms_relative_base","kallsyms_names","kallsyms_token_table",
          "kallsyms_markers","kallsyms_seqs_of_names","kallsyms_token_index"]:
    print(("EXPORTED " if s in exp else "MISSING  ") + s)
