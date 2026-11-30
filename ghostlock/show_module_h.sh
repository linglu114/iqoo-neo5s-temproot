#!/bin/bash
cd /home/builder/kernel-54 || exit 1
echo "=== ANDROID_KABI in module.h ==="
grep -n "ANDROID_KABI" include/linux/module.h
echo "=== struct module start line ==="
grep -n "struct module {" include/linux/module.h
echo "=== tail of struct module (last 60 lines before closing) ==="
awk 'NR>=330 && NR<=620' include/linux/module.h | grep -n "" | tail -80
echo ALLDONE
