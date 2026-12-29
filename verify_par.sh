#!/usr/bin/env bash
set -euo pipefail

# Compilación y verificación paralela multi-núcleo de todas las suites punk
echo "=== punk Parallel Build & Verify (multi-core) ==="
FILES=(
    examples/verify_all.pnk
    examples/hola.pnk
    examples/bench_loop.pnk
    examples/bench_fib.pnk
    selfhost/punk_ssa.pnk
    selfhost/punk_safety.pnk
    selfhost/punk_targets.pnk
    selfhost/punk_formats.pnk
    selfhost/punk_fmt.pnk
    selfhost/punk_bench.pnk
    selfhost/punk_arena.pnk
    selfhost/punk_typesys.pnk
    selfhost/punk_debug.pnk
    selfhost/punk_json.pnk
    selfhost/punk_fpu.pnk
    selfhost/punk_fuzz.pnk
    selfhost/punk_core_check.pnk
    selfhost/punk_ext.pnk
)

PIDS=()
for f in "${FILES[@]}"; do
    out="/tmp/punk_par_$$_$(basename "$f" .pnk)"
    ./punk "$f" "$out" &
    PIDS+=("$!")
done

FAIL=0
for pid in "${PIDS[@]}"; do
    wait "$pid" || FAIL=$((FAIL + 1))
done

rm -f /tmp/punk_par_$$_*
echo "Compiled ${#FILES[@]} modules in parallel (failures = $FAIL)"
exit "$FAIL"
