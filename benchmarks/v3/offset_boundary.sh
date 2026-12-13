#!/usr/bin/env bash
# Check both sides of offset versioning's runtime guard with real loads.
set -euo pipefail
work=$1
jar=$2
antlr=$3
mkdir -p "$work"
cat > "$work/offset-boundary.spl" <<'SPL'
int scan(int a[8], int limit) {
    int i = 2147483644;
    int sum = 0;
    while (i < limit) {
        sum = sum + a[i+2] + a[i-1];
        i = i+1;
    }
    return sum;
}
SPL
cat > "$work/offset-boundary.c" <<'C'
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/mman.h>

extern int scan(int32_t *, int32_t) __asm__("spl.fn.scan");

int main(void) {
    const size_t bytes = (size_t)1 << 34;
    int32_t *storage = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
                            MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
    assert(storage != MAP_FAILED);
    int32_t *base = storage + ((size_t)1 << 31);
    /* Only two pages of the virtual mapping need physical storage. */
    base[INT32_MAX - 4] = 5;
    base[INT32_MAX - 3] = 7;
    base[INT32_MAX - 2] = 11;
    base[INT32_MAX - 1] = 13;
    base[INT32_MAX] = 17;
    base[INT32_MIN] = 19;
    assert(scan(base, INT32_MAX - 4) == 0);
    assert(scan(base, INT32_MAX - 3) == 0);
    assert(scan(base, INT32_MAX - 2) == 18);
    assert(scan(base, INT32_MAX - 1) == 42);
    assert(scan(base, INT32_MAX) == 72);
    assert(munmap(storage, bytes) == 0);
    puts("offset guard and i32 wrap: 5 cases passed");
}
C
java -cp "$jar:$antlr" Main --emit-ir "$work/offset-boundary.spl" > "$work/offset-boundary.ll"
opt-19 -passes=verify -disable-output "$work/offset-boundary.ll"
rg -q '^offset.fast\.' "$work/offset-boundary.ll"
clang-19 -Wno-override-module -O0 "$work/offset-boundary.ll" "$work/offset-boundary.c" -o "$work/offset-boundary"
"$work/offset-boundary"
