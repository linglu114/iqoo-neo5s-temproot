#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>
#include <errno.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <dirent.h>
int main(void){
  const char*p="/proc/sla/wlan_stats";
  errno=0; int fd=open(p,O_RDONLY);
  printf("open %s rc=%d errno=%d (%s)\n",p,fd,errno,strerror(errno));
  if(fd>=0){struct stat st; if(fstat(fd,&st)==0) printf("  size=%lld\n",(long long)st.st_size);
    void*m=mmap(0,4096,PROT_READ,MAP_SHARED,fd,0);
    printf("  mmap=%p errno=%d (%s)\n",m,errno,strerror(errno));
    if(m!=MAP_FAILED){unsigned long long v=0; memcpy(&v,m,8); printf("  first8=%016llx\n",v); munmap(m,4096);}
    close(fd);}
  errno=0; DIR*d=opendir("/proc/sla");
  printf("opendir /proc/sla rc=%d errno=%d\n",d!=0,errno);
  if(d) closedir(d);
  errno=0; int k=open("/proc/kallsyms",O_RDONLY);
  printf("open /proc/kallsyms rc=%d errno=%d (%s)\n",k,errno,strerror(errno));
  if(k>=0){char b[256]; int n=read(k,b,255); if(n>0){b[n]=0; printf("  line: %.120s\n",b);} close(k);}
  errno=0; int s=open("/sys/fs/selinux/enforce",O_RDONLY);
  printf("open enforce rc=%d errno=%d\n",s,errno);
  if(s>=0){char c=0; int n=read(s,&c,1); printf("  enforce byte=%c\n",n>0?c:'?'); close(s);}
  return 0;
}
