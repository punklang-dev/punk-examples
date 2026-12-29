# punk-examples

Real, runnable, zero-dependency programs written in [**punk**](https://github.com/punklang-dev/punk) — from classic computer science algorithms and data structures to 60fps 3D games, raw syscall HTTP servers, and bare-metal hardware demos.

Every single example compiles to a tiny static x86-64 ELF64 binary with **0 `libc`, 0 `libX11`, 0 GC, and 0 external libraries**.

---

## Quick Run

```bash
git clone https://github.com/punklang-dev/punk.git
git clone https://github.com/punklang-dev/punk-examples.git

# Run any example directly (~2 ms compile + execute):
./punk/punk punk-examples/quicksort_and_bsearch.pnk

# Or compile to a standalone static binary:
./punk/punkc punk-examples/game_of_life.pnk /tmp/life && /tmp/life
```

---

## 1. Algorithms, Data Structures & Real Logic (Best Starting Points)

These examples are heavily commented and designed to teach idiomatic `punk` patterns (recursion, `&VecI64`/`&mut VecI64` borrowing, Structure-of-Arrays, byte buffers, and zero-allocation loops):

| Example | Concepts Covered | What It Does |
|---|---|---|
| [**`quicksort_and_bsearch.pnk`**](quicksort_and_bsearch.pnk) | Recursion, Lomuto partition, `&mut VecI64`, Binary Search | Sorts an array in place, verifies sorted order, and runs O(log n) binary searches. |
| [**`dijkstra_shortest_path.pnk`**](dijkstra_shortest_path.pnk) | Graphs, adjacency matrix, greedy relaxation, path reconstruction | Computes shortest paths from Node 0 across a weighted network and prints the optimal route `0 → 2 → 1 → 3 → 5`. |
| [**`task_scheduler_soa.pnk`**](task_scheduler_soa.pnk) | Idiomatic **Structure-of-Arrays (SoA)**, priority scheduling | Zero-GC priority task scheduler over parallel `VecI64` columns with timeline and average wait metrics. |
| [**`rle_compression.pnk`**](rle_compression.pnk) | `bytes("...")`, byte-stream encoding/decoding, round-trip checks | Compresses repetitive byte data by 81% using Run-Length Encoding and verifies exact byte-for-byte lossless restoration. |
| [**`game_of_life.pnk`**](game_of_life.pnk) | 2D cellular automata, double-buffered grids, raw `sys_write_byte` | Runs Conway's Game of Life (Glider + Blinker on a 16×8 toroidal grid) and renders live ASCII generations. |
| [**`sieve.pnk`**](sieve.pnk) | Sieve of Eratosthenes | Fast prime number sieve in pure integer arrays. |
| [**`fibonacci.pnk`**](fibonacci.pnk) | Recursion & iteration | Classic Fibonacci sequence computation. |

---

## 2. 60fps Native X11 Games (0 `libX11`, 0 SDL, 0 OpenGL)

| Example | Binary Size | Description |
|---|---|---|
| [**`doom.pnk`**](doom.pnk) | **34.4 KB** | Full 60fps 3D raycasting FPS with double-buffered X11 Pixmap blitting, procedural 16×16 wall textures, distance fog, Z-buffered Imps with AI & fireballs, shotgun, medkits, minimap, and HUD. |
| [**`breakout.pnk`**](breakout.pnk) | **9.8 KB** | Playable 60fps 2D brick-breaker arcade game over raw X11 Unix socket. |
| [**`x11_window.pnk`**](x11_window.pnk) | **~5 KB** | Minimal raw X11 window creation and event-handling reference. |

```bash
./punk/punkc punk-examples/doom.pnk /tmp/punk_doom && /tmp/punk_doom "$XAUTHORITY"
./punk/punkc punk-examples/breakout.pnk /tmp/punk_breakout && /tmp/punk_breakout "$XAUTHORITY"
```

---

## 3. Systems, Networking, Benchmarks & Bare-Metal

| Example | Description |
|---|---|
| [**`http_server.pnk`**](http_server.pnk) | Raw Linux syscall TCP HTTP/1.1 server (0 `libc`). |
| [**`baremetal.pnk`**](baremetal.pnk) | Minimal zero-OS bare-metal kernel skeleton. |
| [**`esp32_blink.pnk`**](esp32_blink.pnk) | Hardware GPIO register blinking example targeting ESP32. |
| [**`bench_fib.pnk`**](bench_fib.pnk) / [**`bench_loop.pnk`**](bench_loop.pnk) | Tight CPU performance benchmarks for comparing against `gcc -O3`. |
| [**`hello.pnk`**](hello.pnk) | Minimal "Hello, world!" starter (~1.4 KB static ELF64). |

---

## Ecosystem

- [**`punk`**](https://github.com/punklang-dev/punk) — Core language, self-hosted compiler & 9-chapter documentation
- [**`punkOS`**](https://github.com/punklang-dev/punkOS) — Bootable UEFI x86-64 graphical operating system (61 KB)
- [**`punkWeb`**](https://github.com/punklang-dev/punkWeb) — 100% native zero-dependency web browser (TLS 1.3 + DOM + CSS + Flexbox + SVG + JS)

## License

Dual-licensed under **MIT OR Apache-2.0**.
