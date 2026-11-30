// sladiag.c - read-only诊断: 验证 /proc/sla/wlan_stats 窗口里 comm 命中给出的指针是否真为 task_struct
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <errno.h>
#include <signal.h>
#include <setjmp.h>
#include <stdint.h>
#include <sys/mman.h>
#include <sys/prctl.h>

static sigjmp_buf jb;
static volatile int sbb_on = 0;
static void sbb_handler(int s) { (void)s; if (sbb_on) siglongjmp(jb, 1); _exit(2); }
static uint64_t r64(unsigned char *m, size_t o) { uint64_t v; memcpy(&v, m + o, 8); return v; }
static int cmp64(const void *a, const void *b) { uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b; return x < y ? -1 : (x > y ? 1 : 0); }
static int kin(uint64_t v) { return (v >> 48) == 0xffffULL && (v & 7) == 0; }

static unsigned char *M; static unsigned char *OK; static uint64_t K; static size_t L, NP;

static int readq(uint64_t va, uint64_t *out) {
  if (va < K || va + 8 > K + L) return 0;
  size_t o = (size_t)(va - K);
  if (!OK[o / 4096] || !OK[(o + 7) / 4096]) return 0;
  *out = r64(M, o); return 1;
}

static void check_task(uint64_t t, const char *tag) {
  uint64_t pw, rc, cr, rp;
  if (!readq(t + 0xb4, &pw)) { printf("  [%s] %016llx  (不可读/不在窗口)\n", tag, (unsigned long long)t); return; }
  uint32_t prio = (uint32_t)pw, sp = (uint32_t)(pw >> 32);
  int g1 = readq(t + 0x840, &rc), g2 = readq(t + 0x848, &cr), g3 = readq(t + 0x6a0, &rp);
  printf("  [%s] %016llx prio=%u static=%u rc=%016llx%s cr=%016llx%s rp=%016llx%s\n",
    tag, (unsigned long long)t, prio, sp,
    (unsigned long long)rc, (g1 && kin(rc)) ? "" : "!", (unsigned long long)cr, (g2 && kin(cr)) ? "" : "!",
    (unsigned long long)rp, (g3 && kin(rp)) ? "" : "!");
  if (g2 && kin(cr)) {
    uint64_t u = 0, e = 0;
    int a = readq(cr + 4, &u), b = readq(cr + 20, &e);
    printf("      cred uid=%u gid=%u (r=%d)  euid=%u egid=%u (r=%d)\n",
      (unsigned)u, (unsigned)(u >> 32), a, (unsigned)e, (unsigned)(e >> 32), b);
  }
}

int main(int argc, char **argv) {
  const char *base = (argc > 1) ? argv[1] : "sld";
  char mark[24];
  snprintf(mark, sizeof mark, "%s%x", base, (unsigned)getpid());
  prctl(PR_SET_NAME, mark, 0, 0, 0);
  printf("[D] comm=[%s] pid=%d uid=%d\n", mark, getpid(), getuid());

  int fd = open("/proc/sla/wlan_stats", O_RDONLY);
  if (fd < 0) { perror("open"); return 1; }
  M = MAP_FAILED;
  for (size_t s = (1024u << 20); s >= (16u << 20); s >>= 1) {
    M = mmap(NULL, s, PROT_READ, MAP_SHARED, fd, 0);
    if (M != MAP_FAILED) { L = s; break; }
  }
  if (M == MAP_FAILED) { perror("mmap"); return 1; }
  printf("[D] mmap L=%zu MB\n", L >> 20);

  struct sigaction sa; memset(&sa, 0, sizeof sa);
  sa.sa_handler = sbb_handler; sigemptyset(&sa.sa_mask);
  sigaction(SIGBUS, &sa, NULL); sigaction(SIGSEGV, &sa, NULL);

  NP = L / 4096;
  OK = calloc(NP, 1);
  if (!OK) return 1;
  size_t okp = 0;
  for (size_t i = 0; i < NP; i++) {
    sbb_on = 1;
    if (sigsetjmp(jb, 1) == 0) { volatile char c = M[i * 4096]; (void)c; OK[i] = 1; okp++; }
    sbb_on = 0;
  }
  printf("[D] pages ok=%zu/%zu (%.1f MB)\n", okp, NP, okp * 4096.0 / 1048576.0);

  size_t cap = 4u << 20, n = 0;
  uint64_t *kv = malloc(cap * sizeof *kv);
  if (!kv) return 1;
  for (size_t i = 0; i < NP; i++) {
    if (!OK[i]) continue;
    size_t b = i * 4096;
    for (size_t o = b; o + 8 <= b + 4096; o += 8) {
      uint64_t v = r64(M, o);
      if ((v >> 48) != 0xffffULL || v <= o) continue;
      if (n < cap) kv[n++] = (v - o) & ~0xfffULL;
    }
  }
  uint64_t bestn = 0; K = 0;
  if (n) {
    qsort(kv, n, sizeof *kv, cmp64);
    size_t run = 1;
    for (size_t i = 1; i <= n; i++) {
      if (i < n && kv[i] == kv[i - 1]) run++;
      else { if (run > bestn) { bestn = run; K = kv[i - 1]; } run = 1; }
    }
  }
  printf("[D] K=%016llx votes=%llu samples=%zu\n", (unsigned long long)K, (unsigned long long)bestn, n);
  if (!K) return 1;

  size_t ml = strlen(mark);
  int found = 0;
  for (size_t i = 0; i < NP; i++) {
    if (!OK[i]) continue;
    size_t b = i * 4096;
    unsigned char *page = M + b;
    size_t off = 0;
    for (;;) {
      unsigned char *q = memmem(page + off, 4096 - off, mark, ml);
      if (!q) break;
      size_t p = b + (size_t)(q - page);
      found++;
      printf("\n[H#%d] win_off=0x%zx winVA=%016llx\n", found, p, (unsigned long long)(K + p));
      if (p >= 40) {
        uint64_t v = r64(M, p - 40);
        printf("  rec(p-40) ptr=%016llx %s\n", (unsigned long long)v, kin(v) ? "kptr" : "NOT-kptr");
        if (kin(v)) check_task(v, "task?");
      }
      printf("  -- 以 p 为 comm 反推 task 基址 (comm_off 0x200..0x400) --\n");
      int bestk = -1;
      for (int k = 0x200; k <= 0x400; k += 8) {
        if (p < (size_t)k) continue;
        size_t t = p - (size_t)k;
        if (!OK[t / 4096] || !OK[(t + 0x900) / 4096]) continue;
        uint64_t pw = r64(M, t + 0xb4), rc = r64(M, t + 0x840), cr = r64(M, t + 0x848);
        uint32_t prio = (uint32_t)pw, sp = (uint32_t)(pw >> 32);
        if (prio >= 1 && prio <= 139 && sp >= 1 && sp <= 139 && prio <= sp && kin(rc) && kin(cr)) {
          uint64_t u = 0; int g = readq(cr + 4, &u);
          printf("  * off=0x%x task=%016llx prio=%u/%u rc=%016llx cr=%016llx cred_uid=%u(got=%d)\n",
                 k, (unsigned long long)(K + t), prio, sp, (unsigned long long)rc, (unsigned long long)cr,
                 g ? (unsigned)u : 0, g);
          if (bestk < 0) bestk = k;
        }
      }
      if (bestk > 0) printf("  ==> comm_off=0x%x\n", bestk);
      off = (size_t)(q - page) + 1;
    }
  }
  printf("\n[D] mark occurrences = %d\n", found);
  return 0;
}
