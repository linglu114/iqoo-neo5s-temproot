
p = "/mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock/absmod.c"
lines = open(p, encoding="utf-8").read().split("\n")
i = next(k for k, l in enumerate(lines) if "--- kmsg tail ---" in l)
# find the closing brace of dump_kmsg_tail after i
j = next(k for k in range(i, len(lines)) if lines[k].strip() == "}")
insert = [
    '    printf("--- kmsg module lines ---\\n");',
    '    {',
    '        char *save = NULL;',
    '        int shown = 0;',
    '        for (char *ln = strtok_r(kb, "\\n", &save); ln && shown < 40;',
    '             ln = strtok_r(NULL, "\\n", &save)) {',
    '            if (strstr(ln, "kernelsu") || strstr(ln, "module") || strstr(ln, "ELF")',
    '                || strstr(ln, "vermagic") || strstr(ln, "reloc")',
    '                || strstr(ln, "symbol") || strstr(ln, "insmod")) {',
    '                printf("%s\\n", ln);',
    '                shown++;',
    '            }',
    '        }',
    '    }',
    '    printf("--- end module lines ---\\n");',
]
lines = lines[:j] + insert + lines[j:]
open(p, "w", encoding="utf-8").write("\n".join(lines))
print("inserted at line", j)
