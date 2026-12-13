#!/usr/bin/env bash
set -euo pipefail
work=$1
jar=$2
antlr=$3
mkdir -p "$work"
cat > "$work/guard.spl" <<'SPL'
int dot(int a[64], int b[64], int n, int seed) {
    int i = 0;
    int sum = seed;
    while (i < n) {
        sum = sum + a[i] * b[i];
        i = i + 1;
    }
    return sum + i;
}
SPL
cat > "$work/guard.c" <<'C'
#include <assert.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/mman.h>
#include <unistd.h>

extern int32_t dot(int32_t *, int32_t *, int32_t, int32_t) __asm__("spl.fn.dot");

int main(void) {
    size_t page = (size_t)sysconf(_SC_PAGESIZE);
    void *left = mmap(NULL, page * 2, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    void *right = mmap(NULL, page * 2, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    assert(left != MAP_FAILED && right != MAP_FAILED);
    void *left_end = (char *)left + page;
    void *right_end = (char *)right + page;
    assert(mprotect(left_end, page, PROT_NONE) == 0);
    assert(mprotect(right_end, page, PROT_NONE) == 0);
    assert(dot(left_end, right_end, INT_MIN, 19) == 19);
    unsigned cases = 1;
    for (int n = 0; n <= 65; ++n) {
        int32_t *a = (int32_t *)left_end - n;
        int32_t *b = (int32_t *)right_end - n;
        uint32_t sum = (uint32_t)INT_MAX + n;
        uint32_t same = sum;
        for (int i = 0; i < n; ++i) {
            a[i] = INT_MIN + i * 129;
            b[i] = 19 * i - 117;
            sum += (uint32_t)a[i] * (uint32_t)b[i];
            same += (uint32_t)a[i] * (uint32_t)a[i];
        }
        assert((uint32_t)dot(a, b, n, INT_MAX) == sum);
        assert((uint32_t)dot(a, a, n, INT_MAX) == same);
        cases += 2;
    }
    assert(munmap(left, 2 * page) == 0);
    assert(munmap(right, 2 * page) == 0);
    printf("dot at protected page boundary: %u cases passed\n", cases);
}
C
java -cp "$jar:$antlr" Main --emit-ir "$work/guard.spl" > "$work/guard.ll"
opt-19 -passes=verify -disable-output "$work/guard.ll"
rg -q '^simd.short\.' "$work/guard.ll"
clang-19 -Wno-override-module -O0 "$work/guard.ll" "$work/guard.c" -o "$work/guard"
"$work/guard"
