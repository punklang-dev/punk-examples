# punk-examples

Games, servers, benchmarks, and bare-metal demos written in **100% pure [punk](https://github.com/punklang-dev/punk)** (zero C, zero Rust, zero LLVM, zero `libc`).

## Featured Demos

| File | Description | Run |
|---|---|---|
| `doom.pnk` | 3D raycaster FPS (zero-flicker X11 double-buffer, textures, Imps AI, HUD) | `punk doom.pnk /tmp/doom && /tmp/doom "$XAUTHORITY"` |
| `breakout.pnk` | 60 FPS 2D X11 Breakout with bitmap HUD | `punk breakout.pnk /tmp/brk && /tmp/brk "$XAUTHORITY"` |
| `http_server.pnk` | Native Linux TCP IPv4 HTTP/1.1 server (zero `libc`) | `punk http_server.pnk` |
| `x11_window.pnk` | Raw Linux X11 desktop window (zero `libX11`) | `punk x11_window.pnk /tmp/x11 && /tmp/x11 "$XAUTHORITY"` |
| `esp32_blink.pnk` | Bare-metal RISC-V RV32IM GPIO blink for ESP32-C3 | `punk --target=esp32c3 esp32_blink.pnk blink.bin` |
| `sieve.pnk` | Prime sieve benchmark (`100k` primes in `1.11 ms`) | `punk sieve.pnk` |
| `bench_fib.pnk` | Recursive `fib(40)` benchmark (`83 ms`, faster than `gcc -O3` & `rustc -O3`) | `punk bench_fib.pnk` |

## Requirements

Clone the compiler from **[`punklang-dev/punk`](https://github.com/punklang-dev/punk)** and run any `.pnk` file directly:

```bash
git clone https://github.com/punklang-dev/punk.git
git clone https://github.com/punklang-dev/punk-examples.git
./punk/punk punk-examples/hello.pnk
```

## License

Dual-licensed under `MIT OR Apache-2.0`.
