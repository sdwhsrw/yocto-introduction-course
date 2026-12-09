#!/bin/bash
export PATH="/home/sun/Desktop/learn/yocto/lecture01/aarch64--glibc--stable-2024.05-1/bin:$PATH"
export CROSS_COMPILE=aarch64-linux-

{
    printf 'CROSS_COMPILE=%s\n' "$CROSS_COMPILE"
    "${CROSS_COMPILE}gcc" --version &&
    make clean &&
    make
} 2>&1 | tee build.log
build_status=${PIPESTATUS[0]}
printf 'Build exit status: %d\n' "$build_status" | tee -a build.log