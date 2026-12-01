import zipfile,os
for n in ('aidl','shared'):
    z=zipfile.ZipFile(n+'.aar')
    print(n, z.namelist()[:8])
    if 'classes.jar' in z.namelist():
        open(n+'-classes.jar','wb').write(z.read('classes.jar'))
        print('  jar', os.path.getsize(n+'-classes.jar'))

