#!/bin/bash
set -e
W=D:/Data/Work/Project/IQOO-Neo5S/ghostlock
sed -e 's/post_ksu_check3\.sh/post_ksu_check5.sh/g' -e 's/ips56\.txt/ips57.txt/g' -e 's/run_v56\.log/run_v57.log/g' -e 's/v56 direct6 hooks/v57 su install/' "$W/run_ksu_v56.sh" > "$W/run_ksu_v57.sh"
grep -n "post_ksu_check5\|ips57\|v57" "$W/run_ksu_v57.sh" | head -6
