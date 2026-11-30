import subprocess, sys
ko='/home/builder/ksunext/kernel/kernelsu.ko'
subprocess.run(['aarch64-linux-gnu-objcopy','--dump-section','.modinfo=/tmp/mi.bin',ko],check=True)
data=open('/tmp/mi.bin','rb').read()
print('orig len',len(data))
old=b'vermagic=5.4.302-g73e89fa56fdb SMP preempt mod_unload aarch64'
new=b'vermagic=5.4.281-qgki-g00caa393cdd5 SMP preempt mod_unload aarch64'
assert old in data, 'old vermagic not found'
data=data.replace(old,new,1)
open('/tmp/mi2.bin','wb').write(data)
print('new len',len(data))
subprocess.run(['aarch64-linux-gnu-objcopy','--update-section','.modinfo=/tmp/mi2.bin',ko],check=True)
subprocess.run(['aarch64-linux-gnu-strip','--strip-debug',ko],check=True)
out=subprocess.run(['aarch64-linux-gnu-modinfo',ko],capture_output=True,text=True)
print([l for l in out.stdout.splitlines() if 'vermagic' in l or 'name' in l][:4])
import os; print('size',os.path.getsize(ko))