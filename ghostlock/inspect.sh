#!/system/bin/sh
Z=$(pidof zygote64); S=$(pidof system_server); L=$(pidof lspd)
echo "zygote64=$Z ss=$S lspd=$L"
echo "libzygisk_in_zygote=$(grep -c libzygisk /proc/$Z/maps)"
echo "libzygisk_in_ss=$(grep -c libzygisk /proc/$S/maps)"
echo "vector_in_ss=$(grep -c vector /proc/$S/maps)"
/data/adb/lspd/cli status 2>&1 | head -4
echo "enforce=$(getenforce) uname=$(uname -s)"