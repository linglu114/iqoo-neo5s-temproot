import os,sys
for p in sys.argv[1:]:
    if not os.path.exists(p):
        print(p, "MISSING"); continue
    tot=0; n=0
    for root,dirs,files in os.walk(p):
        for f in files:
            try:
                tot+=os.path.getsize(os.path.join(root,f)); n+=1
            except OSError: pass
    print(f"{p}  files={n}  {tot/1024/1024:.1f} MB")
