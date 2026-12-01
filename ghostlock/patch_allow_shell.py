import sys
P="/home/builder/ksunext/kernel/core/init.c"
s=open(P,encoding="utf-8").read()
a="bool allow_shell = false;"
if s.count(a)!=1: print("COUNT",s.count(a)); sys.exit(1)
s=s.replace(a,"bool allow_shell = true;")
open(P,"w",encoding="utf-8").write(s)
print("OK allow_shell=true")