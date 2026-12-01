import zipfile
src='lsp222/daemon.apk'
patched='daemon_file.apk'
out='daemon_file_out.apk'
zin_p=zipfile.ZipFile(patched)
newdex=zin_p.read('classes.dex')
zin=zipfile.ZipFile(src)
zout=zipfile.ZipFile(out,'w')
for it in zin.infolist():
    data = newdex if it.filename=='classes.dex' else zin.read(it.filename)
    zout.writestr(it, data)
zout.close()
print('ok', len(newdex))
