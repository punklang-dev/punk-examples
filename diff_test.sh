#!/usr/bin/env bash
set -euo pipefail

# Differential testing: compara salida de punk (100% self-hosted) contra gcc -O3!
cat > /tmp/diff_punk.pnk << 'EOF'
fn fib(n: i64) -> i64 {
    if n <= 1 { return n }
    return fib(n - 1) + fib(n - 2)
}
fn main() -> i64 {
    let mut x = 13
    x = ((x << 3) ^ 42) + 7
    let mut sum = 0
    for i in 1..101 {
        sum += i
    }
    println("{}", fib(25) + x + sum)
    return 0
}
EOF

cat > /tmp/diff_c.c << 'EOF'
#include <stdint.h>
#include <stdio.h>
static int64_t fib(int64_t n) {
    if (n <= 1) return n;
    return fib(n - 1) + fib(n - 2);
}
int main(void) {
    int64_t x = 13;
    x = ((x << 3) ^ 42) + 7;
    int64_t sum = 0;
    for (int64_t i = 1; i < 101; i++) sum += i;
    printf("%lld\n", (long long)(fib(25) + x + sum));
    return 0;
}
EOF

gcc -O3 /tmp/diff_c.c -o /tmp/diff_c_bin
OUT_PUNK=$(./punk /tmp/diff_punk.pnk)
OUT_GCC=$(/tmp/diff_c_bin)
rm -f /tmp/diff_punk.pnk /tmp/diff_c.c /tmp/diff_c_bin

echo "punk : $OUT_PUNK"
echo "gcc  : $OUT_GCC"
if [ "$OUT_PUNK" = "$OUT_GCC" ]; then
    echo "DIFFERENTIAL TEST OK (punk == gcc -O3)!"
    exit 0
else
    echo "DIFFERENTIAL TEST FAILED!"
    exit 1
fi
