#!/bin/bash
cd /mnt/d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app
ls -l build/native/core/route/ 2>&1 | head
echo "=== nm select_stack_route.o ==="
aarch64-linux-gnu-nm -C build/native/core/route/select_stack_route.o 2>/dev/null | grep -i 'do_pselect\|reserve_standard' 
echo "=== nm tcp ==="
aarch64-linux-gnu-nm -C build/native/core/route/tcp_zerocopy_route.o 2>/dev/null | grep -i 'do_tcp'
echo "=== 条件编译? ==="
grep -n 'ifdef\|if defined\|LSPRIVILEGE_' src/core/route/select_stack_route.cpp | head -20
