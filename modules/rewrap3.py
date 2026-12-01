
import sys, zipfile, shutil
src = sys.argv[1]   # original daemon.apk
patched = sys.argv[2] # apktool rebuilt apk
out = sys.argv[3]
with zipfile.ZipFile(src, 'r') as zin:
    infos = zin.infolist()
    data = {i.filename: zin.read(i.filename) for i in infos}
with zipfile.ZipFile(patched, 'r') as zp:
    newdex = zp.read('classes.dex')
if 'classes.dex' not in data:
    print('NO classes.dex in src'); sys.exit(1)
data['classes.dex'] = newdex
with zipfile.ZipFile(out, 'w') as zout:
    for i in infos:
        zi = zipfile.ZipInfo(i.filename, date_time=i.date_time)
        zi.compress_type = i.compress_type
        zi.external_attr = i.external_attr
        zi.create_system = i.create_system
        zout.writestr(zi, data[i.filename])
print('OK out=%s size=%d dex=%d' % (out, len(open(out,'rb').read()), len(newdex)))
