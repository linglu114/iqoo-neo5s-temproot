import zipfile
for n in ('api','provider'):
    z=zipfile.ZipFile(n+'.aar')
    print(n, z.namelist())
    open(n+'-classes.jar','wb').write(z.read('classes.jar'))
print('ok')
