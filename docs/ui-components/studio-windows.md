# UI components comparison in a Roblox Studio client

Each pair runs the same player task with Facet controls and with plain Instances, against real Roblox Instances in a Roblox Studio play client. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Facet loads from its pinned source with no change. Time is the median Luau time of one workload sample, from the client script profiler at 10 kHz. When a sample is shorter than 5 ms, each reported sample is the mean of several complete samples, so profiler resolution adds less error; the profiler's own start and stop calls are not counted, and code that the task scheduler resumes is. Time range is the lowest and highest measured sample, so a wide range marks a noisy case. Each sample ends with a real frame, so the time includes the deferred tasks and frame callbacks that the steps cause, and excludes idle frame time. Heap is the median retained Luau heap with the workload mounted, after its timed steps, less the heap before the workload was prepared, in KiB. Teardown is the median retained heap after release, less the same baseline. Both use the Verify `gc-witness-low-water/5` method, the same as the headless results: allocation pressure drives full collection cycles, a weak witness detects each cycle, and the reading is the lowest heap after them. Heap counts Luau memory only; engine Instance memory is not in it. Each ratio divides by the plain lane; lower is smaller. A ratio describes one workload on one machine. It does not rank the quality of a library.

## Machine

| Item | Value |
| --- | --- |
| CPU | AMD Ryzen 9 9950X3D 16-Core Processor           |
| Cores | 32 |
| Memory | 62 GiB |
| Model | Micro-Star International Co., Ltd. MS-7E47 |
| Operating system | Microsoft Windows 11 Pro 10.0.26300 |
| Roblox Studio | 0.749.0.7491426 |
| Studio device | hd_1080 |
| Context | client |
| Harness revision | `dee2393` |
| Facet commit | `2208cb1dc8877ce0d4817d5643bd1a71480d4d94` |
| Facet tree | `lute pkg` |
| Date | 2026-12-09 |

Native input calls and the resulting benchmark and library handlers are in the profiler scope for both lanes. Native input routing outside those stacks, rendering, later engine layout and native interpolation are outside the scope. Toast expiry is 0.05 seconds in both lanes; enter and exit durations use the theme. Each case checks the first and last checkpoints and up to 10 evenly spaced checkpoints in an unmeasured parity pass before profiling.

## Results

| Workload | Iterations | Lane | Luau time (us) | Time range (us) | / plain | Heap (KiB) | / plain | Teardown (KiB) | Same checkpoints as plain |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| main-menu-cold | 1 | plain | 1200 | 1000–1300 | 1.00x | 3 | 1.00x | 0 | yes |
| main-menu-cold | 1 | facet | 3700 | 3700–4000 | 3.08x | 166 | 55.33x | 31 | yes |
| hud-60-frames | 60 | plain | 3000 | 2500–3200 | 1.00x | 13 | 1.00x | 0 | yes |
| hud-60-frames | 60 | facet | 6400 | 6200–6700 | 2.13x | 200 | 15.38x | 19 | yes |
| world-markers-50 | 100 | plain | 21731 | 21300–31900 | 1.00x | 197 | 1.00x | 0 | yes |
| world-markers-50 | 100 | facet | 23700 | 21887–31466 | 1.09x | 1293 | 6.56x | 29 | yes |
| inventory-500 | 40 | plain | 10900 | 10300–11002 | 1.00x | 285 | 1.00x | 1 | yes |
| inventory-500 | 40 | facet | 14600 | 13400–15123 | 1.34x | 6386 | 22.41x | 94 | yes |
| shop-filter-200 | 10 | plain | 1800 | 1600–2200 | 1.00x | 61 | 1.00x | 0 | yes |
| shop-filter-200 | 10 | facet | 4503 | 3600–5500 | 2.50x | 1034 | 16.95x | 60 | yes |
| virtual-scroll-2000 | 15 | plain | 2800 | 2600–3003 | 1.00x | 104 | 1.00x | 0 | yes |
| virtual-scroll-2000 | 15 | facet | 6800 | 6100–7464 | 2.43x | 762 | 7.33x | 29 | yes |
| chat-append-250 | 250 | plain | 4000 | 3900–5800 | 1.00x | 40 | 1.00x | 0 | yes |
| chat-append-250 | 250 | facet | 18500 | 15600–20101 | 4.62x | 1048 | 26.20x | 40 | yes |
| card-collection-60 | 1 | plain | 11900 | 11400–12299 | 1.00x | 15 | 1.00x | 0 | yes |
| card-collection-60 | 1 | facet | 37600 | 36300–41603 | 3.16x | 2574 | 171.60x | 40 | yes |
| mixed-scroll-300 | 50 | plain | 1000 | 800–1100 | 1.00x | 37 | 1.00x | 1 | yes |
| mixed-scroll-300 | 50 | facet | 8900 | 8000–9300 | 8.90x | 3916 | 105.84x | 75 | yes |
| settings-17-values | 17 | plain | 9300 | 9300–10800 | 1.00x | 215 | 1.00x | 4 | yes |
| settings-17-values | 17 | facet | 16601 | 15846–17100 | 1.79x | 976 | 4.54x | 75 | yes |
| text-input-200 | 200 | plain | 500 | 400–700 | 1.00x | 8 | 1.00x | 0 | yes |
| text-input-200 | 200 | facet | 1000 | 500–1400 | 2.00x | 165 | 20.62x | 18 | yes |
| button-feedback-50 | 15 | plain | 6200 | 6200–7300 | 1.00x | 29 | 1.00x | 0 | yes |
| button-feedback-50 | 15 | facet | 8100 | 6301–8600 | 1.31x | 346 | 11.95x | 34 | yes |
| stepper-segments-100 | 100 | plain | 21400 | 21158–24001 | 1.00x | 37 | 1.00x | 0 | yes |
| stepper-segments-100 | 100 | facet | 48900 | 47001–49000 | 2.29x | 400 | 10.81x | 68 | yes |
| toast-stream-4 | 8 | plain | 5006 | 4900–5700 | 1.00x | 2 | 1.00x | 0 | yes |
| toast-stream-4 | 8 | facet | 18102 | 17001–19500 | 3.62x | 164 | 82.25x | 28 | yes |
| tabs-5-5-switches | 5 | plain | 3200 | 2500–3608 | 1.00x | 23 | 1.00x | 1 | yes |
| tabs-5-5-switches | 5 | facet | 7200 | 7000–8013 | 2.25x | 852 | 37.04x | 59 | yes |
| radial-8-cycles | 32 | plain | 24100 | 23500–25408 | 1.00x | 62 | 1.00x | 0 | yes |
| radial-8-cycles | 32 | facet | 106253 | 100434–106531 | 4.41x | 732 | 11.89x | 67 | yes |
| navigation-5-6-cycles | 60 | plain | 32318 | 30202–32614 | 1.00x | 7 | 1.00x | 0 | yes |
| navigation-5-6-cycles | 60 | facet | 99127 | 96903–102591 | 3.07x | 299 | 42.71x | 66 | yes |
| leaderboard-100 | 6 | plain | 12136 | 11708–13200 | 1.00x | 51 | 1.00x | 0 | yes |
| leaderboard-100 | 6 | facet | 12800 | 12400–13881 | 1.05x | 7298 | 143.10x | 173 | yes |
| theme-swap-200 | 4 | plain | 400 | 400–400 | 1.00x | 12 | 1.00x | 0 | yes |
| theme-swap-200 | 4 | facet | 300 | 300–700 | 0.75x | 1636 | 136.33x | 202 | yes |
| heavy-screen-20-cycles | 20 | plain | 414479 | 411810–418624 | 1.00x | 20 | 1.00x | 0 | yes |
| heavy-screen-20-cycles | 20 | facet | 709019 | 687470–711246 | 1.71x | 2447 | 125.49x | 358 | yes |
| tile-transfer-10 | 21 | plain | 24705 | 22702–25235 | 1.00x | 52 | 1.00x | 0 | yes |
| tile-transfer-10 | 21 | facet | 47603 | 45103–47800 | 1.93x | 434 | 8.35x | 37 | yes |
| input-type-switch-20 | 20 | plain | 6900 | 6700–7100 | 1.00x | 68 | 1.00x | 0 | yes |
| input-type-switch-20 | 20 | facet | 12202 | 11304–12902 | 1.77x | 782 | 11.50x | 13 | yes |
| localized-text-swap-50 | 10 | plain | 4200 | 3800–4500 | 1.00x | 176 | 1.00x | 0 | yes |
| localized-text-swap-50 | 10 | facet | 6400 | 5800–7500 | 1.52x | 936 | 5.32x | 23 | yes |
| text-size-preference-50 | 8 | plain | 1500 | 1200–1600 | 1.00x | 8 | 1.00x | 1 | yes |
| text-size-preference-50 | 8 | facet | 11604 | 10800–12300 | 7.74x | 983 | 122.88x | 9 | yes |
| phone-rotation-hub | 20 | plain | failed | — | — | — | — | — | — |
| phone-rotation-hub | 20 | facet | failed | — | — | — | — | — | — |
| hud-composition-step-down | 10 | plain | 4000 | 3600–5500 | 1.00x | 9 | 1.00x | 0 | yes |
| hud-composition-step-down | 10 | facet | failed | — | — | — | — | — | — |
| gamepad-grid-6x6 | 35 | plain | failed | — | — | — | — | — | — |
| gamepad-grid-6x6 | 35 | facet | failed | — | — | — | — | — | — |
| drag-reorder-100 | 20 | plain | 47503 | 47002–49800 | 1.00x | 173 | 1.00x | 0 | yes |
| drag-reorder-100 | 20 | facet | 101308 | 97598–101645 | 2.13x | 1866 | 10.78x | 48 | yes |
| modal-on-modal | 12 | plain | 13100 | 12200–13700 | 1.00x | 10 | 1.00x | 1 | yes |
| modal-on-modal | 12 | facet | 47834 | 47539–48402 | 3.65x | 564 | 56.35x | 34 | yes |
| button-native-scale-50 | 6 | plain | 1500 | 1300–2000 | 1.00x | 35 | 1.00x | 0 | yes |
| button-native-scale-50 | 6 | facet | 25800 | 22700–26505 | 17.20x | 630 | 18.01x | 45 | yes |

## Summary

The summary treats Luau time and retained heap alike. Each geometric mean divides a Facet median by the plain median of the same workload and includes every measured workload. A ratio counts a time below 1 us as 1 us and a heap below 1 KiB as 1 KiB.

| Lane | Measured time | Geometric mean time / plain | Measured heap | Geometric mean heap / plain |
| --- | ---: | ---: | ---: | ---: |
| plain | 27 | 1.00x | 27 | 1.00x |
| facet | 27 | 2.51x | 27 | 26.36x |
