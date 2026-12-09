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
| Harness revision | `cf522d6` |
| Facet commit | `6f290ed821eab20d968ad9db46b5490267efe298` |
| Facet tree | `lute pkg` |
| Date | 2026-12-09 |

Native input calls and the resulting benchmark and library handlers are in the profiler scope for both lanes. Native input routing outside those stacks, rendering, later engine layout and native interpolation are outside the scope. Toast expiry is 0.05 seconds in both lanes; enter and exit durations use the theme. Each case checks the first and last checkpoints and up to 10 evenly spaced checkpoints in an unmeasured parity pass before profiling.

## Results

| Workload | Iterations | Lane | Luau time (us) | Time range (us) | / plain | Heap (KiB) | / plain | Teardown (KiB) | Same checkpoints as plain |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| main-menu-cold | 1 | plain | 1000 | 900–1404 | 1.00x | 4 | 1.00x | 1 | yes |
| main-menu-cold | 1 | facet | 3700 | 3600–3800 | 3.70x | 165 | 41.25x | 30 | yes |
| hud-60-frames | 60 | plain | 2500 | 2200–3500 | 1.00x | 13 | 1.00x | 0 | yes |
| hud-60-frames | 60 | facet | 4800 | 3400–5100 | 1.92x | 201 | 15.46x | 45 | yes |
| world-markers-50 | 100 | plain | 22605 | 21200–31702 | 1.00x | 213 | 1.00x | 8 | yes |
| world-markers-50 | 100 | facet | 23800 | 22100–29416 | 1.05x | 1476 | 6.93x | 275 | yes |
| inventory-500 | 40 | plain | 8700 | 8200–9900 | 1.00x | 290 | 1.00x | 1 | yes |
| inventory-500 | 40 | facet | 13802 | 13500–15000 | 1.59x | 6426 | 22.20x | 100 | yes |
| shop-filter-200 | 10 | plain | 1600 | 1300–1800 | 1.00x | 61 | 1.00x | 0 | yes |
| shop-filter-200 | 10 | facet | 3700 | 3200–4000 | 2.31x | 1035 | 16.97x | 68 | yes |
| virtual-scroll-2000 | 15 | plain | 2400 | 1800–3100 | 1.00x | 97 | 1.00x | 1 | yes |
| virtual-scroll-2000 | 15 | facet | 5200 | 5000–5602 | 2.17x | 757 | 7.80x | 28 | yes |
| chat-append-250 | 250 | plain | 3860 | 3700–3900 | 1.00x | 31 | 1.00x | 0 | yes |
| chat-append-250 | 250 | facet | 17126 | 16400–18900 | 4.44x | 1034 | 33.35x | 42 | yes |
| card-collection-60 | 1 | plain | 11800 | 11200–12103 | 1.00x | 16 | 1.00x | 0 | yes |
| card-collection-60 | 1 | facet | 37505 | 37002–38100 | 3.18x | 3122 | 195.12x | 857 | yes |
| mixed-scroll-300 | 50 | plain | 800 | 400–1100 | 1.00x | 29 | 1.00x | 0 | yes |
| mixed-scroll-300 | 50 | facet | 7200 | 6601–7400 | 9.00x | 4461 | 153.83x | 84 | yes |
| settings-17-values | 17 | plain | 9102 | 8200–9400 | 1.00x | 203 | 1.00x | 0 | yes |
| settings-17-values | 17 | facet | 14800 | 13700–15000 | 1.63x | 986 | 4.86x | 72 | yes |
| text-input-200 | 200 | plain | 600 | 200–900 | 1.00x | 8 | 1.00x | 0 | yes |
| text-input-200 | 200 | facet | 1300 | 700–1400 | 2.17x | 161 | 20.12x | 18 | yes |
| button-feedback-50 | 15 | plain | 5500 | 5200–6300 | 1.00x | 34 | 1.00x | 8 | yes |
| button-feedback-50 | 15 | facet | 5701 | 5500–7200 | 1.04x | 350 | 10.29x | 38 | yes |
| stepper-segments-100 | 100 | plain | 20800 | 19908–22902 | 1.00x | 40 | 1.00x | 0 | yes |
| stepper-segments-100 | 100 | facet | 39900 | 39657–40403 | 1.92x | 404 | 10.24x | 68 | yes |
| toast-stream-4 | 8 | plain | 4903 | 3600–5000 | 1.00x | 8 | 1.00x | 0 | yes |
| toast-stream-4 | 8 | facet | 15300 | 14337–18823 | 3.12x | 170 | 21.19x | 32 | yes |
| tabs-5-5-switches | 5 | plain | 3200 | 3000–3800 | 1.00x | 7 | 1.00x | 1 | yes |
| tabs-5-5-switches | 5 | facet | 7300 | 7200–8203 | 2.28x | 861 | 123.00x | 51 | yes |
| radial-8-cycles | 32 | plain | 20200 | 20000–20300 | 1.00x | 74 | 1.00x | 4 | yes |
| radial-8-cycles | 32 | facet | 84043 | 83526–84534 | 4.16x | 742 | 10.03x | 64 | yes |
| navigation-5-6-cycles | 60 | plain | 27201 | 27000–27900 | 1.00x | 14 | 1.00x | 0 | yes |
| navigation-5-6-cycles | 60 | facet | 86600 | 85651–86610 | 3.18x | 304 | 21.71x | 73 | yes |
| leaderboard-100 | 6 | plain | 11300 | 10600–11300 | 1.00x | 58 | 1.00x | 0 | yes |
| leaderboard-100 | 6 | facet | 10500 | 9500–10600 | 0.93x | 7307 | 125.98x | 196 | yes |
| theme-swap-200 | 4 | plain | 500 | 100–600 | 1.00x | 12 | 1.00x | 0 | yes |
| theme-swap-200 | 4 | facet | 900 | 600–900 | 1.80x | 1624 | 135.33x | 194 | yes |
| heavy-screen-20-cycles | 20 | plain | 389700 | 389141–398602 | 1.00x | 148 | 1.00x | 116 | yes |
| heavy-screen-20-cycles | 20 | facet | 664765 | 659356–672206 | 1.71x | 2404 | 16.29x | 330 | yes |
| tile-transfer-10 | 21 | plain | 20500 | 19986–22100 | 1.00x | 51 | 1.00x | 0 | yes |
| tile-transfer-10 | 21 | facet | 42601 | 41801–44000 | 2.08x | 438 | 8.60x | 46 | yes |
| input-type-switch-20 | 20 | plain | 6252 | 5700–6800 | 1.00x | 68 | 1.00x | 0 | yes |
| input-type-switch-20 | 20 | facet | 10050 | 8800–11700 | 1.61x | 841 | 12.37x | 213 | yes |
| localized-text-swap-50 | 10 | plain | 3700 | 3100–4000 | 1.00x | 177 | 1.00x | 0 | yes |
| localized-text-swap-50 | 10 | facet | 5107 | 4600–6100 | 1.38x | 1112 | 6.28x | 254 | yes |
| text-size-preference-50 | 8 | plain | 1200 | 700–1400 | 1.00x | 7 | 1.00x | 0 | yes |
| text-size-preference-50 | 8 | facet | 9800 | 9265–12000 | 8.17x | 1230 | 175.71x | 11 | yes |
| phone-rotation-hub | 20 | plain | failed | — | — | — | — | — | — |
| phone-rotation-hub | 20 | facet | failed | — | — | — | — | — | — |
| hud-composition-step-down | 10 | plain | 3200 | 2900–3400 | 1.00x | 8 | 1.00x | 0 | yes |
| hud-composition-step-down | 10 | facet | failed | — | — | — | — | — | — |
| gamepad-grid-6x6 | 35 | plain | failed | — | — | — | — | — | — |
| gamepad-grid-6x6 | 35 | facet | failed | — | — | — | — | — | — |
| drag-reorder-100 | 20 | plain | 37541 | 36602–37801 | 1.00x | 172 | 1.00x | 0 | yes |
| drag-reorder-100 | 20 | facet | 67148 | 63009–67910 | 1.79x | 2041 | 11.87x | 36 | yes |
| modal-on-modal | 12 | plain | 11533 | 10700–12514 | 1.00x | 11 | 1.00x | 6 | yes |
| modal-on-modal | 12 | facet | 42804 | 40101–43130 | 3.71x | 564 | 51.27x | 34 | yes |
| button-native-scale-50 | 6 | plain | 1400 | 1400–1700 | 1.00x | 34 | 1.00x | 0 | yes |
| button-native-scale-50 | 6 | facet | 17400 | 16702–17700 | 12.43x | 624 | 18.37x | 42 | yes |

## Summary

The summary treats Luau time and retained heap alike. Each geometric mean divides a Facet median by the plain median of the same workload and includes every measured workload. A ratio counts a time below 1 us as 1 us and a heap below 1 KiB as 1 KiB.

| Lane | Measured time | Geometric mean time / plain | Measured heap | Geometric mean heap / plain |
| --- | ---: | ---: | ---: | ---: |
| plain | 27 | 1.00x | 27 | 1.00x |
| facet | 27 | 2.48x | 27 | 24.37x |
