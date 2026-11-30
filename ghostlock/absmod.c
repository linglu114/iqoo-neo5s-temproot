// absmod: bind a .ko's undefined symbols to /proc/kallsyms addresses (SHN_UNDEF -> SHN_ABS)
// then load it with init_module(2). Mirrors ksuinit::load_module from KernelSU-Next.
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>
#include <errno.h>
#include <sys/syscall.h>
#include <sys/stat.h>

typedef struct { uint8_t e_ident[16]; uint16_t e_type, e_machine; uint32_t e_version; uint64_t e_entry, e_phoff, e_shoff; uint32_t e_flags; uint16_t e_ehsize, e_phentsize, e_phnum, e_shentsize, e_shnum, e_shstrndx; } Ehdr;
typedef struct { uint32_t sh_name, sh_type; uint64_t sh_flags, sh_addr, sh_offset, sh_size; uint32_t sh_link, sh_info; uint64_t sh_addralign, sh_entsize; } Shdr;
typedef struct { uint32_t st_name; uint8_t st_info, st_other; uint16_t st_shndx; uint64_t st_value, st_size; } Sym;

#define SHN_UNDEF 0
#define SHN_ABS 0xfff1
#define SHT_SYMTAB 2
#define MAX_NEED 2048

static char name_buf[MAX_NEED][160];
static uint64_t addrs[MAX_NEED];
static int need_n = 0;

static int find_need(const char *n) {
    for (int i = 0; i < need_n; i++) if (!strcmp(name_buf[i], n)) return i;
    return -1;
}

static void dump_kmsg_tail(void) {
    /* SYSLOG_ACTION_READ_ALL (3): slurp the whole ring buffer without clearing.
       /dev/kmsg SEEK_END semantics vary across kernels; klogctl is stable. */
    static char *kb = NULL;
    if (!kb) kb = malloc(4u << 20);
    if (!kb) { printf("(kmsg: oom)\n"); return; }
    int n = (int)syscall(__NR_syslog, 3, kb, (size_t)(4u << 20));
    if (n <= 0) { printf("(klogctl failed: %s)\n", strerror(errno)); return; }
    kb[n] = 0;
    int lines = 0;
    char *p = kb + n;
    while (p > kb && lines < 60) { if (*--p == '\n') lines++; }
    printf("--- kmsg tail ---\n%s\n", p);
    printf("--- kmsg module lines ---\n");
    {
        char *save = NULL;
        int shown = 0;
        for (char *ln = strtok_r(kb, "\n", &save); ln && shown < 40;
             ln = strtok_r(NULL, "\n", &save)) {
            if (strstr(ln, "kernelsu") || strstr(ln, "module") || strstr(ln, "ELF")
                || strstr(ln, "vermagic") || strstr(ln, "reloc")
                || strstr(ln, "symbol") || strstr(ln, "insmod")) {
                printf("%s\n", ln);
                shown++;
            }
        }
    }
    printf("--- end module lines ---\n");
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: %s <ko> [params]\n", argv[0]); return 2; }
    const char *path = argv[1];
    const char *params = argc > 2 ? argv[2] : "";

    /* kptr_restrict=2 hides kallsyms addresses even from some root contexts;
       clear it first if we can (root + CAP_SYS_ADMIN). */
    {
        int kp = open("/proc/sys/kernel/kptr_restrict", O_WRONLY);
        if (kp >= 0) {
            ssize_t w = write(kp, "0", 1);
            printf("kptr_restrict -> 0 (wrote %zd)\n", w);
            close(kp);
        } else {
            printf("cannot set kptr_restrict: %s\n", strerror(errno));
        }
        int kp2 = open("/proc/sys/kernel/kptr_restrict", O_RDONLY);
        if (kp2 >= 0) { char b[8] = {0}; read(kp2, b, 7); printf("kptr_restrict now = %s", b); close(kp2); }
    }

    int fd = open(path, O_RDONLY);
    if (fd < 0) { perror("open ko"); return 1; }
    struct stat st;
    fstat(fd, &st);
    size_t len = st.st_size;
    uint8_t *buf = malloc(len);
    if (read(fd, buf, len) != (ssize_t)len) { perror("read ko"); return 1; }
    close(fd);

    Ehdr *eh = (Ehdr *)buf;
    if (memcmp(eh->e_ident, "\177ELF", 4)) { fprintf(stderr, "not ELF\n"); return 1; }
    if (eh->e_ident[4] != 2) { fprintf(stderr, "not ELF64\n"); return 1; }

    Shdr *sh = (Shdr *)(buf + eh->e_shoff);
    Shdr *sym_sh = NULL, *str_sh = NULL;
    for (int i = 0; i < eh->e_shnum; i++) {
        if (sh[i].sh_type == SHT_SYMTAB) {
            sym_sh = &sh[i];
            if (sh[i].sh_link < eh->e_shnum) str_sh = &sh[sh[i].sh_link];
        }
    }
    if (!sym_sh || !str_sh) { fprintf(stderr, "no symtab\n"); return 1; }

    char *strtab = (char *)(buf + str_sh->sh_offset);
    Sym *syms = (Sym *)(buf + sym_sh->sh_offset);
    size_t nsyms = sym_sh->sh_size / sizeof(Sym);

    printf("sections=%d nsyms=%zu\n", eh->e_shnum, nsyms);

    for (size_t i = 1; i < nsyms; i++) {
        if (syms[i].st_shndx != SHN_UNDEF) continue;
        const char *n = strtab + syms[i].st_name;
        if (!n[0]) continue;
        if (find_need(n) < 0) {
            if (need_n >= MAX_NEED) continue;
            snprintf(name_buf[need_n], sizeof name_buf[0], "%s", n);
            addrs[need_n] = 0;
            need_n++;
        }
    }
    printf("undefined symbols: %d\n", need_n);

    FILE *kf = fopen("/proc/kallsyms", "r");
    if (!kf) { perror("kallsyms"); return 1; }
    char line[1024], addr[40], type, nm[512];
    int found = 0;
    while (fgets(line, sizeof line, kf)) {
        if (sscanf(line, "%39s %c %511s", addr, &type, nm) != 3) continue;
        int idx = find_need(nm);
        if (idx >= 0 && addrs[idx] == 0) {
            addrs[idx] = strtoull(addr, NULL, 16);
            if (addrs[idx]) found++;
        }
    }
    fclose(kf);
    printf("resolved from kallsyms: %d/%d\n", found, need_n);

    int unbound = 0;
    for (int i = 0; i < need_n; i++) {
        if (!addrs[i]) { printf("MISSING %s\n", name_buf[i]); unbound++; }
    }

    for (size_t i = 1; i < nsyms; i++) {
        if (syms[i].st_shndx != SHN_UNDEF) continue;
        const char *n = strtab + syms[i].st_name;
        if (!n[0]) continue;
        int idx = find_need(n);
        if (idx < 0 || !addrs[idx]) continue;
        syms[i].st_shndx = SHN_ABS;
        syms[i].st_value = addrs[idx];
    }

    printf("calling init_module len=%zu unbound=%d\n", len, unbound);
    fflush(stdout);
    long rc = syscall(__NR_init_module, buf, len, params);
    if (rc < 0) {
        printf("init_module FAILED: %s (errno=%d)\n", strerror(errno), errno);
        dump_kmsg_tail();
        return 1;
    }
    printf("init_module OK\n");
    return 0;
}
