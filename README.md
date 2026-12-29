# punk-examples

Curated, real-world, zero-dependency examples for learning and mastering [**punk**](https://github.com/punklang-dev/punk) — organized progressively from your first variables to algorithms, raw Linux syscalls, ESP32-C3 firmware, and 60fps 3D games.

Every example is tested and compiles directly to native machine code with **0 `libc`, 0 `libX11`, 0 GC, and 0 external libraries**.

---

## Quick Start

```bash
git clone https://github.com/punklang-dev/punk.git
git clone https://github.com/punklang-dev/punk-examples.git

# Run any example in ~2 ms:
./punk/punk punk-examples/01-learn/01_hello_and_variables.pnk

# Or compile to a standalone static ELF64 binary:
./punk/punkc punk-examples/02-algorithms/game_of_life.pnk /tmp/life && /tmp/life
```

---

## 1. Learn `punk` Step-by-Step (`01-learn/`)

Start here if you are new to `punk`. Each file is heavily commented and self-contained:

| # | Example | What You Will Learn |
|---|---|---|
| 1 | [`01_hello_and_variables.pnk`](01-learn/01_hello_and_variables.pnk) | `let` vs `let mut`, arithmetic, `if`/`else`, `for`, `while`, `break`, and `println`. |
| 2 | [`02_functions_and_recursion.pnk`](01-learn/02_functions_and_recursion.pnk) | Functions, Euclid's `gcd`/`lcm`, O(n) Fibonacci, and O(log n) binary exponentiation. |
| 3 | [`03_vectors_and_borrowing.pnk`](01-learn/03_vectors_and_borrowing.pnk) | `VecI64`, `&VecI64` read-only borrows, `&mut VecI64` in-place mutation, stats & filtering. |
| 4 | [`04_strings_and_bytes.pnk`](01-learn/04_strings_and_bytes.pnk) | `bytes("...")`, ASCII manipulation, word counting, palindrome check & substring search. |

---

## 2. Algorithms & Data Structures (`02-algorithms/`)

Idiomatic, zero-GC implementations showing how to write fast, cache-friendly logic in `punk`:

| Example | Highlights |
|---|---|
| [`quicksort_and_bsearch.pnk`](02-algorithms/quicksort_and_bsearch.pnk) | Recursive in-place Quicksort (Lomuto partition) + O(log n) Binary Search + sortedness verification. |
| [`dijkstra_shortest_path.pnk`](02-algorithms/dijkstra_shortest_path.pnk) | Weighted directed graph shortest path with parent pointers and optimal route reconstruction. |
| [`min_heap_priority_queue.pnk`](02-algorithms/min_heap_priority_queue.pnk) | Binary Min-Heap (`sift_up` / `sift_down`) on a flat `VecI64` with ascending heapsort extraction. |
| [`task_scheduler_soa.pnk`](02-algorithms/task_scheduler_soa.pnk) | Idiomatic **Structure-of-Arrays (SoA)** priority task scheduler with turnaround & wait-time metrics. |
| [`json_tokenizer.pnk`](02-algorithms/json_tokenizer.pnk) | Zero-allocation JSON lexer/tokenizer over raw byte buffers. |
| [`rle_compression.pnk`](02-algorithms/rle_compression.pnk) | Run-Length Encoding compressor & decompressor (81% ratio) with byte-for-byte lossless check. |
| [`game_of_life.pnk`](02-algorithms/game_of_life.pnk) | Conway's Game of Life (16×8 toroidal grid, Glider + Blinker, live ASCII rendering via `sys_write_byte`). |
| [`prime_sieve.pnk`](02-algorithms/prime_sieve.pnk) | Sieve of Eratosthenes counting all 9,592 primes below 100,000. |

---

## 3. Systems, Networking & Bare-Metal (`03-systems/`)

| Example | Size | Description |
|---|---|---|
| [`http_server.pnk`](03-systems/http_server.pnk) | **3.2 KB** | Pure Linux syscall TCP HTTP/1.1 web server (0 `libc`). |
| [`x11_window.pnk`](03-systems/x11_window.pnk) | **6.9 KB** | Raw X11 protocol GUI window over Unix socket (0 `libX11`). |
| [`esp32_blink.pnk`](03-systems/esp32_blink.pnk) | **ESP32-C3** | Bare-metal RISC-V RV32IM GPIO LED blink firmware (`./punk --target=esp32c3 03-systems/esp32_blink.pnk blink.bin`). |

---

## 4. 60fps Native X11 Games (`04-games/`)

| Example | Size | Description |
|---|---|---|
| [`doom.pnk`](04-games/doom.pnk) | **35 KB** | Full 60fps 3D raycasting FPS with double-buffered X11 Pixmaps, procedural 16×16 wall textures, distance fog, AI Imps, fireballs, shotgun, medkits, minimap & HUD. |
| [`breakout.pnk`](04-games/breakout.pnk) | **12 KB** | Playable 60fps 2D brick-breaker arcade game over raw X11 Unix socket. |

```bash
./punk/punkc punk-examples/04-games/doom.pnk /tmp/punk_doom && /tmp/punk_doom "$XAUTHORITY"
./punk/punkc punk-examples/04-games/breakout.pnk /tmp/punk_breakout && /tmp/punk_breakout "$XAUTHORITY"
```

---

## Ecosystem

- [**`punk`**](https://github.com/punklang-dev/punk) — Core language, self-hosted compiler & 9-chapter documentation
- [**`punkOS`**](https://github.com/punklang-dev/punkOS) — Bootable UEFI x86-64 graphical OS (61 KB)
- [**`punkWeb`**](https://github.com/punklang-dev/punkWeb) — Modern low-RAM web browser (`punkWeb 2.1`) + 100% native 0-dep engine (`punkWeb 1.0`)

## License

Dual-licensed under **MIT OR Apache-2.0**.
