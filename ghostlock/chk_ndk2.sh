#!/bin/bash
cd /home/builder
ls -la android-ndk-r28/ | head
du -sh android-ndk-r28 2>/dev/null
echo "=== unzip -t ==="
unzip -t ndk-r28.zip >/dev/null 2>&1 && echo "zip OK" || echo "zip CORRUPT"
