#include <stdio.h>
#include <stdint.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
#include <errno.h>
#include <string.h>

#define MAGIC1 0xDEADBEEF
#define MAGIC2 0xCAFEBABE
#define GET_INFO 0x80104B02

struct ksu_get_info_cmd { uint32_t version; uint32_t flags; uint32_t features; uint32_t uapi_version; };

int main(void) {
    int fd = -1;
    errno = 0;
    long r = syscall(SYS_reboot, MAGIC1, MAGIC2, 0, &fd);
    printf("reboot rc=%ld errno=%d (%s) fd=%d\n", r, errno, strerror(errno), fd);
    if (fd < 0) { printf("NO_FD\n"); return 1; }
    struct ksu_get_info_cmd info;
    memset(&info, 0, sizeof(info));
    errno = 0;
    int rc = ioctl(fd, GET_INFO, &info);
    printf("ioctl rc=%d errno=%d version=%u flags=0x%x features=0x%x uapi=%u\n", rc, errno, info.version, info.flags, info.features, info.uapi_version);
    int fd2 = -1;
    long r2 = syscall(SYS_reboot, MAGIC1, MAGIC2, 0, &fd2);
    printf("reboot2 rc=%ld fd2=%d\n", r2, fd2);
    close(fd);
    return 0;
}
