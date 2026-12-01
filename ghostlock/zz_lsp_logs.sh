#!/system/bin/sh
echo '=== all LSPosed tags ==='
logcat -b all -d 2>/dev/null | grep -iE 'LSPosed|Lsposed|Vector|vector' | grep -vE 'LSPosedFramework: \[framework,Native\] failed' | head -40
echo '=== framework errors ==='
logcat -b all -d 2>/dev/null | grep -iE 'failed to prepare|prepare for SystemServer|dex2oat|artd' | head -20