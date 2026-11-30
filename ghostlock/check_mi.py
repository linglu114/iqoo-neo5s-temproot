import subprocess, sys, os
ko='/home/builder/ksunext/kernel/kernelsu.ko'
out=subprocess.run(['aarch64-linux-gnu-objdump','-s','-j','.modinfo',ko],capture_output=True,text=True)
print(out.stdout[:1200])
print('size', os.path.getsize(ko))