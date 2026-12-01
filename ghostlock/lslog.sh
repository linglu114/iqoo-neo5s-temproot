#!/system/bin/sh
echo "=== /data/local/tmp *.out *.log by mtime ==="
ls -lt /data/local/tmp/*.out /data/local/tmp/*.log 2>/dev/null | head -30
