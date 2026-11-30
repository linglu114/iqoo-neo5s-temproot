/* perfips.c — 自采样内核 IP：自己循环 syscall，同时用 perf_event_open 对自己采样。
 * 输出每行 16 位小写 hex（行尾），供 slide 匹配脚本按 [0-9a-f]{12,16}$ 提取。
 * 用法: perfips <秒> [syscall_nr]
 */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
#include <pthread.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <linux/perf_event.h>
#include <time.h>

static long perf_open(struct perf_event_attr *a, pid_t pid, int cpu, int grp, unsigned long f){
  return syscall(__NR_perf_event_open, a, pid, cpu, grp, f);
}

#define NPAGES 16
#define PG 4096
static volatile int stop = 0;
static struct perf_event_mmap_page *meta;
static uint8_t *rbuf;

static void *reader(void *arg){
  (void)arg;
  size_t mask = (size_t)NPAGES * PG - 1;
  while (!stop) {
    uint64_t head = meta->data_head;
    __sync_synchronize();
    uint64_t tail = meta->data_tail;
    while (tail < head) {
      struct perf_event_header *h = (struct perf_event_header *)(rbuf + (tail & mask));
      uint32_t sz = h->size;
      if (sz == 0) break;
      if (h->type == PERF_RECORD_SAMPLE) {
        uint64_t ip = *(uint64_t *)((uint8_t *)h + sizeof(*h));
        printf("%016llx\n", (unsigned long long)ip);
      }
      tail += sz;
    }
    meta->data_tail = tail;
    struct timespec ts = {0, 200000};
    nanosleep(&ts, NULL);
  }
  return NULL;
}

int main(int argc, char **argv){
  int secs = argc > 1 ? atoi(argv[1]) : 20;
  long nr  = argc > 2 ? atol(argv[2]) : 173;

  struct perf_event_attr pe;
  memset(&pe, 0, sizeof(pe));
  pe.type = PERF_TYPE_SOFTWARE;
  pe.size = sizeof(pe);
  pe.config = PERF_COUNT_SW_CPU_CLOCK;
  pe.sample_period = 50000;
  pe.sample_type = PERF_SAMPLE_IP;
  pe.exclude_user = 0;
  pe.exclude_kernel = 0;
  pe.exclude_hv = 1;
  pe.wakeup_events = 1;
  pe.disabled = 0;

  int fd = (int)perf_open(&pe, 0, -1, -1, 0);
  if (fd < 0) { perror("perf_event_open"); return 2; }

  size_t map_sz = (size_t)(NPAGES + 1) * PG;
  void *base = mmap(NULL, map_sz, PROT_READ|PROT_WRITE, MAP_SHARED, fd, 0);
  if (base == MAP_FAILED) { perror("mmap"); return 3; }
  meta = (struct perf_event_mmap_page *)base;
  rbuf = (uint8_t *)base + PG;

  pthread_t th;
  pthread_create(&th, NULL, reader, NULL);

  struct timespec t0, t;
  clock_gettime(CLOCK_MONOTONIC, &t0);
  unsigned long n = 0;
  for (;;) {
    syscall(nr); syscall(nr); syscall(nr); syscall(nr);
    n += 4;
    if ((n & 0xFFFF) == 0) {
      clock_gettime(CLOCK_MONOTONIC, &t);
      if (t.tv_sec - t0.tv_sec >= secs) break;
    }
  }
  stop = 1;
  pthread_join(th, NULL);
  fprintf(stderr, "loops=%lu\n", n);
  close(fd);
  return 0;
}
