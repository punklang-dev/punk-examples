# punk-examples

Curated, real-world, zero-dependency examples for learning and mastering [**punk 0.7.0**](https://github.com/punklang-dev/punk) — organized progressively from your first variables to algorithms, 500,000-deep Tail-Call Optimization & 128-bit SSE2 auto-vectorization, packed 1-byte `ByteBuf` CRC-32, native ARM64 (AArch64) cross-compilation, raw Linux syscalls, ESP32-C3 firmware, and 60fps 3D games.

Every single example is verified with **`punk 0.7.0`** (`./run_all.sh`) and compiles directly to native x86-64 / ARM64 / RISC-V machine code with **0 LLVM, 0 `libc`, 0 `libX11`, and 0 GC**.

---

## Quick Start

```bash
git clone https://github.com/punklang-dev/punk.git
git clone https://github.com/punklang-dev/punk-examples.git

# Run any example in ~1.5 ms:
./punk/punk punk-examples/02-algorithms/mandelbrot_ascii.pnk

# Validate syntax/types/borrows without codegen:
./punk/punk check punk-examples/02-algorithms/tail_recursion_and_simd.pnk

# Verify & compile all 21 examples (incl. --json check + ARM64 + ESP32-C3):
cd punk-examples && ./run_all.sh ../punk/punk ../punk/punkc
```

---

## 1. Learn `punk` Step-by-Step (`01-learn/`)

Start here if you are new to `punk`. Each file is heavily commented and self-contained:

| # | Example | Binary Size | What You Will Learn |
|---|---|---:|---|
| 1 | [`01_hello_and_variables.pnk`](01-learn/01_hello_and_variables.pnk) | 1.9 KB | `let` vs `let mut`, arithmetic, `if`/`else`, `for`, `while`, `break`, and `println`. |
| 2 | [`02_functions_and_recursion.pnk`](01-learn/02_functions_and_recursion.pnk) | 1.9 KB | Functions, Euclid's `gcd`/`lcm`, O(n) Fibonacci, and O(log n) binary exponentiation. |
| 3 | [`03_vectors_and_borrowing.pnk`](01-learn/03_vectors_and_borrowing.pnk) | 3.1 KB | `VecI64`, `&VecI64` read-only borrows, `&mut VecI64` in-place mutation, stats & filtering. |
| 4 | [`04_strings_and_bytes.pnk`](01-learn/04_strings_and_bytes.pnk) | 3.7 KB | `bytes("...")`, ASCII manipulation, word counting, palindrome check & substring search. |

---

## 2. Algorithms, Data Structures & `0.6.0` Compiler Showcase (`02-algorithms/`)

Idiomatic, zero-GC implementations showcasing `punk 0.6.0`'s 4-phase native optimizing compiler:

| Example | Binary Size | Highlights |
|---|---:|---|
| [`packed_bytebuf_crc32.pnk`](02-algorithms/packed_bytebuf_crc32.pnk) | 2.1 KB | **NEW in 0.7.0**: 64 KB packed 1-byte `ByteBuf` (8× less RAM than `VecI64`), IEEE 802.3 CRC-32, BCE hoisting, `if` expressions, `..=`, and cost-based inlining. |
| [`tail_recursion_and_simd.pnk`](02-algorithms/tail_recursion_and_simd.pnk) | 3.1 KB | 500,000-deep `jmp rel32` Tail-Call Optimization (O(1) stack), 1M-element SSE2 auto-vectorized fill/sum, `arr[i] +=`, `~` NOT, `for`+`continue`. |
| [`mandelbrot_ascii.pnk`](02-algorithms/mandelbrot_ascii.pnk) | 2.1 KB | **NEW in 0.6.0**: Live 76×28 ASCII Mandelbrot fractal rendered in fixed-point Q12 via raw `sys_write_byte` (0 `libc`, `< 1 ms`). |
| [`prime_sieve.pnk`](02-algorithms/prime_sieve.pnk) | 1.6 KB | Sieve of Eratosthenes counting all 9,592 primes below 100,000 (variable-stride BCE + direct SIB `mov`, 1.00× parity with `gcc -O3`). |
| [`quicksort_and_bsearch.pnk`](02-algorithms/quicksort_and_bsearch.pnk) | 3.1 KB | Recursive in-place Quicksort (Lomuto partition) + O(log n) Binary Search + sortedness verification. |
| [`dijkstra_shortest_path.pnk`](02-algorithms/dijkstra_shortest_path.pnk) | 4.0 KB | Weighted directed graph shortest path with parent pointers and optimal route reconstruction. |
| [`min_heap_priority_queue.pnk`](02-algorithms/min_heap_priority_queue.pnk) | 2.8 KB | Binary Min-Heap (`sift_up` / `sift_down`) on a flat `VecI64` with ascending heapsort extraction. |
| [`task_scheduler_soa.pnk`](02-algorithms/task_scheduler_soa.pnk) | 3.1 KB | Idiomatic **Structure-of-Arrays (SoA)** priority task scheduler with turnaround & wait-time metrics. |
| [`json_tokenizer.pnk`](02-algorithms/json_tokenizer.pnk) | 5.0 KB | Zero-allocation JSON lexer/tokenizer over raw byte buffers. |
| [`rle_compression.pnk`](02-algorithms/rle_compression.pnk) | 3.6 KB | Run-Length Encoding compressor & decompressor with byte-for-byte lossless check. |
| [`game_of_life.pnk`](02-algorithms/game_of_life.pnk) | 3.7 KB | Conway's Game of Life (16×8 toroidal grid, Glider + Blinker, live ASCII rendering). |

---

## 3. Systems, Networking & Bare-Metal (`03-systems/`)

| Example | Binary Size | Description |
|---|---:|---|
| [`http_server.pnk`](03-systems/http_server.pnk) | **3.3 KB** | Pure Linux syscall TCP HTTP/1.1 web server (0 `libc`). |
| [`x11_window.pnk`](03-systems/x11_window.pnk) | **6.9 KB** | Raw X11 protocol GUI window over Unix socket (0 `libX11`). |
| [`arm64_hello.pnk`](03-systems/arm64_hello.pnk) | **540 B** | **NEW in 0.7.0**: Standalone Linux ARM64 (AArch64) ELF64 binary with `svc #0` + TCO (`./punk --target=arm64 03-systems/arm64_hello.pnk arm64_hello`). |
| [`esp32_blink.pnk`](03-systems/esp32_blink.pnk) | **128 B** | Bare-metal RISC-V RV32IM GPIO LED blink firmware (`./punk --target=esp32c3 03-systems/esp32_blink.pnk blink.bin`). |

---

## 4. 60fps Native X11 Games (`04-games/`)

| Example | Binary Size | Description |
|---|---:|---|
| [`doom.pnk`](04-games/doom.pnk) | **32.9 KB** | Full 60fps 3D raycasting FPS with double-buffered X11 Pixmaps, procedural 16×16 wall textures, distance fog, AI Imps, fireballs, shotgun, medkits, minimap & HUD. |
| [`breakout.pnk`](04-games/breakout.pnk) | **11.4 KB** | Playable 60fps 2D brick-breaker arcade game over raw X11 Unix socket. |

```bash
./punk/punkc punk-examples/04-games/doom.pnk /tmp/punk_doom && /tmp/punk_doom "$XAUTHORITY"
./punk/punkc punk-examples/04-games/breakout.pnk /tmp/punk_breakout && /tmp/punk_breakout "$XAUTHORITY"
```

---

## Ecosystem

- [**`punk`**](https://github.com/punklang-dev/punk) — Core language, 4-phase optimizing self-hosted compiler (`0.6.0`) & 9-chapter documentation
- [**`punkOS`**](https://github.com/punklang-dev/punkOS) — Bootable UEFI x86-64 graphical OS
- [**`punkWeb`**](https://github.com/punklang-dev/punkWeb) — Modern low-RAM web browser (`punkWeb 2.1`) + 100% native 0-dep engine (`punkWeb 1.0`)

## License

Dual-licensed under **MIT OR Apache-2.0**.
