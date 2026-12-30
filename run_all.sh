#!/usr/bin/env bash
set -euo pipefail

PUNK="${1:-../punk/punk}"
PUNKC="${2:-../punk/punkc}"

if [ ! -x "$PUNKC" ]; then
    echo "Usage: ./run_all.sh [path/to/punk] [path/to/punkc]"
    exit 1
fi

echo "=== Verifying all punk-examples with $($PUNK --version) ==="
TMP="/tmp/punk_ex_verify_$$"
trap 'rm -f "$TMP"' EXIT

for f in 01-learn/*.pnk 02-algorithms/*.pnk; do
    "$PUNK" check --json "$f" | python3 -m json.tool >/dev/null
    "$PUNKC" "$f" "$TMP"
    "$TMP" >/dev/null
    printf "  [PASS]  %-46s (%6d bytes)\n" "$f" "$(stat -c%s "$TMP")"
done

for f in 03-systems/http_server.pnk 03-systems/x11_window.pnk 04-games/breakout.pnk 04-games/doom.pnk; do
    "$PUNKC" "$f" "$TMP"
    printf "  [BUILD] %-46s (%6d bytes, x86-64)\n" "$f" "$(stat -c%s "$TMP")"
done

"$PUNK" --target=arm64 03-systems/arm64_hello.pnk "$TMP"
file "$TMP" | grep -q "ARM aarch64"
printf "  [BUILD] %-46s (%6d bytes, ARM64)\n" "03-systems/arm64_hello.pnk" "$(stat -c%s "$TMP")"

"$PUNK" --target=esp32c3 03-systems/esp32_blink.pnk "$TMP"
printf "  [BUILD] %-46s (%6d bytes, ESP32-C3)\n" "03-systems/esp32_blink.pnk" "$(stat -c%s "$TMP")"

echo "=== ALL 21 EXAMPLES VERIFIED OK! ==="
