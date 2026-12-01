#!/bin/bash
echo "=== config selinux develop ==="
grep -E 'SECURITY_SELINUX_DEVELOP|SECURITY_SELINUX_BOOTPARAM' /mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/device_config
echo "=== 5.10 conf 全文 ==="
cat /mnt/d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app/app/src/main/assets/kernel_profiles/5.10.236-android12-9-00014-gb97c62c4e7d1.conf 2>/dev/null || ls /mnt/d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app/app/src/main/assets/kernel_profiles/
