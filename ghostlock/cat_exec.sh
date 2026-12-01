#!/bin/bash
cd /mnt/d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app/app/src/main/assets/kernel_profiles
for f in execution-select-stack.conf execution-tuning.conf execution-tcp-zerocopy.conf kernelsnitch-6x.conf credential-6x.conf 5.15-template.conf; do echo "=== $f ==="; cat "$f"; done
