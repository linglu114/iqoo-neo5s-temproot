import zipfile, sys
src='lsp222/daemon.apk'
patched='daemon_patched.apk'
out='daemon_out.apk'
zin_p=zipfile.ZipFile(patched)
newdex=zin_p.read('classes.dex')
zin=zipfile.ZipFile(src)
zout=zipfile.ZipFile(out,'w')
for it in zin.infolist():
    data = newdex if it.filename=='classes.dex' else zin.read(it.filename)
    zout.writestr(it, data)
zout.close()
print('ok', len(newdex))