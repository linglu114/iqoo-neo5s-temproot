#!/bin/bash
cd /home/builder/ksunext/kernel || exit 1
echo "=== files with init in name ==="
find . -name "*.c" | grep -i init | head -20
echo "=== grep kernelsu_init ==="
grep -rn "kernelsu_init\|module_init(\|late_initcall" --include=*.c . | head -30
