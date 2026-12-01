#!/system/bin/sh
echo '=== who holds inode 1112374 (zn_monitor) ==='
for p in /proc/[0-9]*; do
  if ls -l $p/fd 2>/dev/null | grep -q 'socket:\[1112374\]'; then
    echo "PID=${p#/proc/} CMD=$(tr '\0' ' ' < $p/cmdline 2>/dev/null)"
  fi
done
echo '=== who holds inode 1831392 / 1830395 / 1831791 ==='
for p in /proc/[0-9]*; do
  for ino in 1831392 1830395 1831791; do
    if ls -l $p/fd 2>/dev/null | grep -q "socket:\[$ino\]"; then echo "PID=${p#/proc/} ino=$ino CMD=$(tr '\0' ' ' < $p/cmdline 2>/dev/null)"; fi
  done
done
echo DONE