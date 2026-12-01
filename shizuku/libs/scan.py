import zipfile,re
z=zipfile.ZipFile('api-classes.jar')
for n in z.namelist():
    if not n.endswith('.class'): continue
    b=z.read(n)
    for m in re.finditer(rb'newProcess|createProcess|exec|IRemoteProcess|IShizukuService', b):
        print(n, m.group().decode(), m.start())
