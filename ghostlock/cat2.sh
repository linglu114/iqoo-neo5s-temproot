#!/system/bin/sh
echo "########## chk3.out (01:51) ##########"
cat /data/local/tmp/chk3.out 2>/dev/null
echo
echo "########## diagvec_c2.out head+key (01:23) ##########"
head -30 /data/local/tmp/diagvec_c2.out 2>/dev/null
echo "..."
grep -E "libzygisk|vector|zygote_state|inject_state|hook_mode|lspd|ss=" /data/local/tmp/diagvec_c2.out 2>/dev/null | head -20
