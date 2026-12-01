#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
sudo apt-get install -y g++-aarch64-linux-gnu 2>&1 | tail -6
echo "---"
aarch64-linux-gnu-g++ --version | head -2
