#!/bin/bash
cd /tmp || exit 1
for v in 5.4.281 5.4.302; do
  curl -sL --max-time 60 "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/plain/include/linux/module.h?h=v$v" -o m$v.h
  echo "$v size: $(wc -c < m$v.h 2>/dev/null)"
  head -3 m$v.h
done
echo "=== diff 281 vs 302 ==="
diff -u m5.4.281.h m5.4.302.h | head -60
echo "=== diff local tree vs 281 ==="
diff -u m5.4.281.h /home/builder/kernel-54/include/linux/module.h | head -40
echo ALLDONE
