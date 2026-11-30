#!/bin/bash
set -e
mkdir -p /home/builder/hello
cat > /home/builder/hello/hello.c <<'EOF'
#include <linux/module.h>
#include <linux/kernel.h>

static int __init hello_init(void)
{
	pr_info("hello54: init\n");
	return 0;
}

static void __exit hello_exit(void)
{
	pr_info("hello54: exit\n");
}

module_init(hello_init);
module_exit(hello_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("minimal test module");
EOF
cat > /home/builder/hello/Makefile <<'EOF'
obj-m := hello.o
EOF
cd /home/builder/hello
make -C /home/builder/kernel-54/out M=$PWD ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- CC=aarch64-linux-gnu-gcc modules 2>&1 | tail -5
ls -l hello.ko
