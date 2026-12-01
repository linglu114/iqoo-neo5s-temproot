import pathlib
p = pathlib.Path('/home/builder/ksunext/kernel/feature/sucompat.c')
s = p.read_text()
if 'linux/string.h' not in s:
    s = s.replace('#include "linux/file.h"', '#include <linux/string.h>\n#include "linux/file.h"', 1)
    p.write_text(s)
    print('include added')
else:
    print('already')