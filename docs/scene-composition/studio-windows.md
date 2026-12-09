# Scene composition library comparison in a Roblox Studio client

Each lane runs the same workloads against real Roblox Instances in a Roblox Studio play client. Libraries load from their pinned source, or from their published Roblox release model, with no change to library code. Time is the median Luau time of one workload sample, from the client script profiler at 10 kHz. When a sample is shorter than 5 ms, each reported sample is the mean of several complete samples, so profiler resolution adds less error; the profiler's own start and stop calls are not counted, and code that the task scheduler resumes is. Time range is the lowest and highest measured sample, so a wide range marks a noisy case. Each update in a sample ends with a real frame, so the time includes the deferred tasks and frame callbacks that the update causes, and excludes idle frame time. Heap is the median retained Luau heap with the workload mounted, after its timed steps, less the heap before the workload was prepared, in KiB. Teardown is the median retained heap after release, less the same baseline. Both use the Verify `gc-witness-low-water/5` method, the same as the headless results: allocation pressure drives full collection cycles, a weak witness detects each cycle, and the reading is the lowest heap after them. Heap counts Luau memory only; engine Instance memory is not in it. Each ratio divides by the plain lane, which does the same work with no library; lower is smaller. A ratio describes one workload on one machine. It does not rank the quality of a library.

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
| Date | 2026-12-09 |

## Results

| Workload | Iterations | Lane | Luau time (us) | Time range (us) | / plain | Heap (KiB) | / plain | Teardown (KiB) | Same tree as plain |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| update-leaf | 20 | plain | 2600 | 2200–3600 | 1.00x | 58 | 1.00x | 1 | yes |
| update-leaf | 20 | blend | 3200 | 3001–3600 | 1.23x | 765 | 13.19x | 1 | yes |
| update-leaf | 20 | compose | 3265 | 3000–3500 | 1.26x | 101 | 1.74x | 3 | yes |
| update-leaf | 20 | fusion | 3300 | 3100–3900 | 1.27x | 68 | 1.17x | 1 | yes |
| update-leaf | 20 | fusion-charm | 3900 | 3600–4400 | 1.50x | 61 | 1.05x | 0 | yes |
| update-leaf | 20 | react | 3500 | 2900–3700 | 1.35x | 348 | 6.00x | 0 | yes |
| update-leaf | 20 | react-reflex | 3900 | 3000–4200 | 1.50x | 293 | 5.05x | 0 | yes |
| update-leaf | 20 | react-upstream | 3000 | 2900–3500 | 1.15x | 284 | 4.90x | 0 | yes |
| update-leaf | 20 | roact | 3400 | 3100–3500 | 1.31x | 458 | 7.90x | 1 | yes |
| update-leaf | 20 | seam | 3500 | 2800–3900 | 1.35x | 40 | 0.69x | 1 | yes |
| update-leaf | 20 | signals | 3300 | 3200–3600 | 1.27x | 58 | 1.00x | 0 | yes |
| update-leaf | 20 | vide | 3900 | 3500–4300 | 1.50x | 3 | 0.05x | 1 | yes |
| update-batched | 20 | plain | 8300 | 7200–8700 | 1.00x | 20 | 1.00x | 0 | yes |
| update-batched | 20 | blend | 16700 | 16300–18600 | 2.01x | 909 | 45.45x | 0 | yes |
| update-batched | 20 | compose | 11073 | 10800–11804 | 1.33x | 394 | 19.70x | 10 | yes |
| update-batched | 20 | fusion | 25400 | 24400–26700 | 3.06x | 508 | 25.40x | 0 | yes |
| update-batched | 20 | fusion-charm | 48402 | 46304–49700 | 5.83x | 1077 | 53.85x | 0 | yes |
| update-batched | 20 | react | 13400 | 11900–14300 | 1.61x | 533 | 26.65x | 0 | yes |
| update-batched | 20 | react-reflex | 27160 | 26524–27812 | 3.27x | 793 | 39.65x | 15 | yes |
| update-batched | 20 | react-upstream | 13500 | 13000–13800 | 1.63x | 477 | 23.85x | 0 | yes |
| update-batched | 20 | roact | 14700 | 14100–16403 | 1.77x | 867 | 43.35x | 0 | yes |
| update-batched | 20 | seam | 23702 | 21400–24500 | 2.86x | 1849 | 92.45x | 8 | yes |
| update-batched | 20 | signals | 13609 | 13200–14001 | 1.64x | 604 | 30.20x | 0 | yes |
| update-batched | 20 | vide | 13200 | 12700–13901 | 1.59x | 332 | 16.60x | 0 | yes |
| update-repeated | 10 | plain | 350 | 150–450 | 1.00x | 2 | 1.00x | 1 | yes |
| update-repeated | 10 | blend | 3300 | 3050–3601 | 9.43x | 8 | 4.00x | 1 | yes |
| update-repeated | 10 | compose | 500 | 300–700 | 1.43x | 6 | 3.00x | 3 | yes |
| update-repeated | 10 | fusion | 22706 | 22301–23101 | 64.87x | 13 | 6.50x | 0 | yes |
| update-repeated | 10 | fusion-charm | 1250 | 1100–1550 | 3.57x | 6 | 3.00x | 0 | yes |
| update-repeated | 10 | react | 5800 | 5000–6204 | 16.57x | 0 | 0.50x | 1 | yes |
| update-repeated | 10 | react-reflex | 900 | 600–1000 | 2.57x | 4 | 2.00x | 0 | yes |
| update-repeated | 10 | react-upstream | 6200 | 5500–6900 | 17.71x | 0 | 0.50x | 0 | yes |
| update-repeated | 10 | roact | 7100 | 6900–7200 | 20.29x | 6 | 3.00x | 1 | yes |
| update-repeated | 10 | seam | 1500 | 1300–1900 | 4.29x | 3 | 1.50x | 0 | yes |
| update-repeated | 10 | signals | 1050 | 950–1150 | 3.00x | 4 | 2.00x | 0 | yes |
| update-repeated | 10 | vide | 1000 | 800–1300 | 2.86x | 2 | 1.00x | 0 | yes |
| branch-swap | 20 | plain | 27342 | 26236–27933 | 1.00x | 2 | 1.00x | 1 | yes |
| branch-swap | 20 | blend | 30640 | 29843–31257 | 1.12x | 35 | 17.50x | 8 | yes |
| branch-swap | 20 | compose | 28000 | 27501–28701 | 1.02x | 13 | 6.50x | 1 | yes |
| branch-swap | 20 | fusion | 29226 | 28740–33925 | 1.07x | 5 | 2.50x | 1 | yes |
| branch-swap | 20 | fusion-charm | 29602 | 29208–31102 | 1.08x | 7 | 3.50x | 0 | yes |
| branch-swap | 20 | react | 31400 | 30404–35700 | 1.15x | 10 | 5.00x | 0 | yes |
| branch-swap | 20 | react-reflex | 31400 | 31100–32705 | 1.15x | 26 | 13.00x | 7 | yes |
| branch-swap | 20 | react-upstream | 32309 | 31107–33900 | 1.18x | 17 | 8.50x | 1 | yes |
| branch-swap | 20 | roact | 29501 | 27903–31900 | 1.08x | 31 | 15.50x | 14 | yes |
| branch-swap | 20 | seam | 29600 | 28219–31502 | 1.08x | 26 | 13.00x | 8 | yes |
| branch-swap | 20 | signals | 27500 | 26806–29812 | 1.01x | 13 | 6.50x | 1 | yes |
| branch-swap | 20 | vide | 30000 | 29003–31500 | 1.10x | 12 | 6.00x | 1 | yes |
| keyed-prepend | 10 | plain | 3750 | 3400–4000 | 1.00x | 56 | 1.00x | 0 | yes |
| keyed-prepend | 10 | blend | 8003 | 7100–8402 | 2.13x | 1703 | 30.41x | 0 | yes |
| keyed-prepend | 10 | compose | 6500 | 6001–7300 | 1.73x | 489 | 8.73x | 19 | yes |
| keyed-prepend | 10 | fusion (workaround) | 26400 | 25700–27400 | 7.04x | 1508 | 26.93x | 0 | yes |
| keyed-prepend | 10 | fusion-charm (workaround) | 24200 | 23700–24900 | 6.45x | 1502 | 26.82x | 1 | yes |
| keyed-prepend | 10 | react | 16001 | 15302–16600 | 4.27x | 777 | 13.88x | 0 | yes |
| keyed-prepend | 10 | react-reflex | 16100 | 15400–18307 | 4.29x | 778 | 13.89x | 0 | yes |
| keyed-prepend | 10 | react-upstream | 15800 | 15600–17400 | 4.21x | 778 | 13.89x | 0 | yes |
| keyed-prepend | 10 | roact | 9000 | 7600–9400 | 2.40x | 365 | 6.52x | 0 | yes |
| keyed-prepend | 10 | seam | 17600 | 16202–18800 | 4.69x | 2420 | 43.21x | 0 | yes |
| keyed-prepend | 10 | signals | 3750 | 3550–3952 | 1.00x | 67 | 1.20x | 9 | yes |
| keyed-prepend | 10 | vide | 7900 | 7600–8500 | 2.11x | 635 | 11.34x | 1 | yes |
| keyed-insert | 10 | plain | 2450 | 2250–2550 | 1.00x | 65 | 1.00x | 0 | yes |
| keyed-insert | 10 | blend | 5601 | 5300–6000 | 2.29x | 1702 | 26.18x | 1 | yes |
| keyed-insert | 10 | compose | 4650 | 3550–4751 | 1.90x | 467 | 7.18x | 15 | yes |
| keyed-insert | 10 | fusion (workaround) | 17700 | 16700–21200 | 7.22x | 1500 | 23.08x | 0 | yes |
| keyed-insert | 10 | fusion-charm (workaround) | 17200 | 16332–18700 | 7.02x | 1510 | 23.23x | 1 | yes |
| keyed-insert | 10 | react | 11201 | 10100–12800 | 4.57x | 811 | 12.48x | 8 | yes |
| keyed-insert | 10 | react-reflex | 12148 | 10701–12900 | 4.96x | 811 | 12.48x | 0 | yes |
| keyed-insert | 10 | react-upstream | 12400 | 11600–12904 | 5.06x | 811 | 12.48x | 0 | yes |
| keyed-insert | 10 | roact | 6300 | 5900–7700 | 2.57x | 365 | 5.62x | 0 | yes |
| keyed-insert | 10 | seam | 14200 | 12600–15200 | 5.80x | 2420 | 37.23x | 0 | yes |
| keyed-insert | 10 | signals | 2650 | 2450–3058 | 1.08x | 66 | 1.02x | 0 | yes |
| keyed-insert | 10 | vide | 5500 | 4600–6100 | 2.24x | 627 | 9.65x | 0 | yes |
| keyed-shuffle | 10 | plain | 2850 | 2600–3250 | 1.00x | 116 | 1.00x | 1 | yes |
| keyed-shuffle | 10 | blend | 5300 | 5000–6200 | 1.86x | 1633 | 14.08x | 0 | yes |
| keyed-shuffle | 10 | compose | 5700 | 5500–5900 | 2.00x | 501 | 4.32x | 19 | yes |
| keyed-shuffle | 10 | fusion | 22600 | 20901–23200 | 7.93x | 1384 | 11.93x | 0 | yes |
| keyed-shuffle | 10 | fusion-charm | 21602 | 20402–22002 | 7.58x | 1386 | 11.95x | 0 | yes |
| keyed-shuffle | 10 | react | 20800 | 17800–21204 | 7.30x | 775 | 6.68x | 0 | yes |
| keyed-shuffle | 10 | react-reflex | 20600 | 20100–21100 | 7.23x | 777 | 6.70x | 0 | yes |
| keyed-shuffle | 10 | react-upstream | 20839 | 20406–21604 | 7.31x | 832 | 7.17x | 0 | yes |
| keyed-shuffle | 10 | roact | 7400 | 6901–8200 | 2.60x | 361 | 3.11x | 8 | yes |
| keyed-shuffle | 10 | seam | 14400 | 13400–15802 | 5.05x | 2408 | 20.76x | 1 | yes |
| keyed-shuffle | 10 | signals | 2850 | 2710–3050 | 1.00x | 126 | 1.09x | 0 | yes |
| keyed-shuffle | 10 | vide | 5300 | 5200–7000 | 1.86x | 679 | 5.85x | 0 | yes |
| events | 1 | plain | 2200 | 1900–3300 | 1.00x | 9 | 1.00x | 0 | yes |
| events | 1 | blend | 2607 | 2500–3000 | 1.19x | 1 | 0.11x | 9 | yes |
| events | 1 | compose | 2500 | 2100–2900 | 1.14x | 11 | 1.22x | 2 | yes |
| events | 1 | fusion | 3400 | 2500–3700 | 1.55x | 1 | 0.11x | 0 | yes |
| events | 1 | fusion-charm | 3000 | 2700–3800 | 1.36x | 2 | 0.22x | 0 | yes |
| events | 1 | react | 3000 | 2600–3700 | 1.36x | 0 | 0.11x | 0 | yes |
| events | 1 | react-reflex | 3100 | 2500–3100 | 1.41x | 1 | 0.11x | 0 | yes |
| events | 1 | react-upstream | 2800 | 2700–2900 | 1.27x | 9 | 1.00x | 0 | yes |
| events | 1 | roact | 2300 | 1900–3100 | 1.05x | 2 | 0.22x | 0 | yes |
| events | 1 | seam | 2500 | 2300–2800 | 1.14x | 1 | 0.11x | 0 | yes |
| events | 1 | signals | 2500 | 2200–3000 | 1.14x | 1 | 0.11x | 0 | yes |
| events | 1 | vide | 5000 | 3800–5401 | 2.27x | 2 | 0.22x | 1 | yes |
| animate-many | 1 | plain | 8300 | 6700–9200 | 1.00x | 80 | 1.00x | 0 | yes |
| animate-many | 1 | blend | 22609 | 21900–23600 | 2.72x | 1787 | 22.34x | 1 | yes |
| animate-many | 1 | compose | 25803 | 23701–26101 | 3.11x | 483 | 6.04x | 17 | yes |
| animate-many | 1 | fusion | 92507 | 92100–95300 | 11.15x | 1120 | 14.00x | 0 | yes |
| animate-many | 1 | fusion-charm | 92000 | 86947–94201 | 11.08x | 1121 | 14.01x | 0 | yes |
| animate-many | 1 | react | unsupported: React and ReactRoblox do not include a spring. Adding an animation library would change what this lane measures. | — | — | — | — | — | — |
| animate-many | 1 | react-reflex | unsupported: React and ReactRoblox do not include a spring. Adding an animation library would change what this lane measures. | — | — | — | — | — | — |
| animate-many | 1 | react-upstream | unsupported: React and ReactRoblox do not include a spring. Adding an animation library would change what this lane measures. | — | — | — | — | — | — |
| animate-many | 1 | roact | unsupported: Roact does not include a spring. | — | — | — | — | — | — |
| animate-many | 1 | seam | 44482 | 42400–45301 | 5.36x | 2898 | 36.23x | 0 | yes |
| animate-many | 1 | signals | unsupported: Signals is a state library. Springs are outside its scope. | — | — | — | — | — | — |
| animate-many | 1 | vide | 26400 | 25400–29800 | 3.18x | 400 | 5.00x | 0 | yes |
| status-panel | 10 | plain | 2950 | 2500–3201 | 1.00x | 22 | 1.00x | 0 | yes |
| status-panel | 10 | blend | 3700 | 3400–4000 | 1.25x | 84 | 3.82x | 0 | yes |
| status-panel | 10 | compose | 3550 | 3350–4182 | 1.20x | 52 | 2.36x | 5 | yes |
| status-panel | 10 | fusion | 4500 | 4100–4750 | 1.53x | 78 | 3.55x | 0 | yes |
| status-panel | 10 | fusion-charm | 4700 | 4500–5000 | 1.59x | 84 | 3.82x | 1 | yes |
| status-panel | 10 | react | 5300 | 4900–5900 | 1.80x | 57 | 2.59x | 0 | yes |
| status-panel | 10 | react-reflex | 5300 | 4404–5600 | 1.80x | 60 | 2.73x | 0 | yes |
| status-panel | 10 | react-upstream | 5400 | 5200–5800 | 1.83x | 58 | 2.64x | 1 | yes |
| status-panel | 10 | roact | 3550 | 3200–3950 | 1.20x | 45 | 2.05x | 0 | yes |
| status-panel | 10 | seam | 4500 | 4300–4700 | 1.53x | 156 | 7.09x | 1 | yes |
| status-panel | 10 | signals | 3300 | 2850–3550 | 1.12x | 22 | 1.00x | 1 | yes |
| status-panel | 10 | vide | 4000 | 3900–4500 | 1.36x | 47 | 2.14x | 0 | yes |
| scene-3d | 10 | plain | 3250 | 3150–3800 | 1.00x | 11 | 1.00x | 0 | yes |
| scene-3d | 10 | blend | 7000 | 6702–7804 | 2.15x | 542 | 49.27x | 1 | yes |
| scene-3d | 10 | compose | 4700 | 4300–4900 | 1.45x | 162 | 14.73x | 2 | yes |
| scene-3d | 10 | fusion | 24800 | 23700–26100 | 7.63x | 528 | 48.00x | 1 | yes |
| scene-3d | 10 | fusion-charm | 23800 | 23603–23801 | 7.32x | 516 | 46.91x | 1 | yes |
| scene-3d | 10 | react | 5300 | 4800–5803 | 1.63x | 223 | 20.27x | 0 | yes |
| scene-3d | 10 | react-reflex | 5102 | 5100–5300 | 1.57x | 225 | 20.45x | 0 | yes |
| scene-3d | 10 | react-upstream | 5300 | 4900–6300 | 1.63x | 231 | 21.00x | 0 | yes |
| scene-3d | 10 | roact | 5200 | 5000–5400 | 1.60x | 566 | 51.45x | 1 | yes |
| scene-3d | 10 | seam | 13700 | 12900–15001 | 4.22x | 1763 | 160.27x | 0 | yes |
| scene-3d | 10 | signals | 9901 | 9700–10200 | 3.05x | 683 | 62.09x | 0 | yes |
| scene-3d | 10 | vide | 6400 | 5700–7900 | 1.97x | 211 | 19.18x | 0 | yes |
| derived-diamond | 3 | plain | 100 | 100–150 | 1.00x | 1 | 1.00x | 0 | yes |
| derived-diamond | 3 | blend | 125 | 125–200 | 1.25x | 13 | 13.00x | 1 | yes |
| derived-diamond | 3 | compose | 125 | 125–125 | 1.25x | 9 | 9.00x | 3 | yes |
| derived-diamond | 3 | fusion | 200 | 175–250 | 2.00x | 17 | 17.00x | 8 | yes |
| derived-diamond | 3 | fusion-charm | 225 | 200–401 | 2.25x | 11 | 11.00x | 1 | yes |
| derived-diamond | 3 | react | 567 | 467–633 | 5.67x | 5 | 5.00x | 0 | yes |
| derived-diamond | 3 | react-reflex | 533 | 533–567 | 5.33x | 23 | 23.00x | 5 | yes |
| derived-diamond | 3 | react-upstream | 533 | 467–567 | 5.33x | 5 | 5.00x | 2 | yes |
| derived-diamond | 3 | roact | 175 | 100–225 | 1.75x | 16 | 16.00x | 1 | yes |
| derived-diamond | 3 | seam | 250 | 200–500 | 2.50x | 21 | 21.00x | 0 | yes |
| derived-diamond | 3 | signals | 150 | 125–175 | 1.50x | 10 | 10.00x | 0 | yes |
| derived-diamond | 3 | vide | 250 | 225–300 | 2.50x | 14 | 14.00x | 0 | yes |
| derived-chain-100 | 3 | plain | 100 | 100–200 | 1.00x | 4 | 1.00x | 0 | yes |
| derived-chain-100 | 3 | blend | 500 | 250–725 | 5.00x | 336 | 84.00x | 0 | yes |
| derived-chain-100 | 3 | compose | 250 | 250–375 | 2.50x | 87 | 21.75x | 0 | yes |
| derived-chain-100 | 3 | fusion | 700 | 550–875 | 7.00x | 121 | 30.25x | 0 | yes |
| derived-chain-100 | 3 | fusion-charm | 650 | 550–775 | 6.50x | 131 | 32.75x | 1 | yes |
| derived-chain-100 | 3 | react | 800 | 667–1100 | 8.00x | 114 | 28.50x | 8 | yes |
| derived-chain-100 | 3 | react-reflex | 1000 | 900–1250 | 10.00x | 323 | 80.75x | 11 | yes |
| derived-chain-100 | 3 | react-upstream | 1000 | 833–1067 | 10.00x | 114 | 28.50x | 7 | yes |
| derived-chain-100 | 3 | roact | 200 | 175–250 | 2.00x | 7 | 1.75x | 0 | yes |
| derived-chain-100 | 3 | seam | 1100 | 850–1450 | 11.00x | 265 | 66.25x | 0 | yes |
| derived-chain-100 | 3 | signals | 400 | 350–450 | 4.00x | 175 | 43.75x | 1 | yes |
| derived-chain-100 | 3 | vide | 225 | 200–275 | 2.25x | 94 | 23.50x | 0 | yes |
| derived-fan-in-1000 | 3 | plain | 125 | 100–175 | 1.00x | 17 | 1.00x | 0 | yes |
| derived-fan-in-1000 | 3 | blend | 375 | 300–475 | 3.00x | 1514 | 89.06x | 1 | yes |
| derived-fan-in-1000 | 3 | compose | 425 | 375–625 | 3.40x | 555 | 32.65x | 3 | yes |
| derived-fan-in-1000 | 3 | fusion | 2067 | 1834–2100 | 16.53x | 889 | 52.29x | 0 | yes |
| derived-fan-in-1000 | 3 | fusion-charm | 2450 | 1850–2550 | 19.60x | 2821 | 165.94x | 0 | yes |
| derived-fan-in-1000 | 3 | react | 2201 | 1900–2400 | 17.61x | 645 | 37.94x | 50 | yes |
| derived-fan-in-1000 | 3 | react-reflex | 8056 | 7042–11500 | 64.45x | 5708 | 335.76x | 94 | yes |
| derived-fan-in-1000 | 3 | react-upstream | 2234 | 1833–2300 | 17.87x | 645 | 37.94x | 42 | yes |
| derived-fan-in-1000 | 3 | roact | 650 | 575–775 | 5.20x | 102 | 6.00x | 1 | yes |
| derived-fan-in-1000 | 3 | seam | 2850 | 2700–3150 | 22.80x | 2947 | 173.35x | 1 | yes |
| derived-fan-in-1000 | 3 | signals | 1627 | 1200–1867 | 13.02x | 1197 | 70.41x | 0 | yes |
| derived-fan-in-1000 | 3 | vide | 850 | 725–1025 | 6.80x | 520 | 30.59x | 1 | yes |
| filter-as-you-type | 1 | plain | 6900 | 6600–7100 | 1.00x | 41 | 1.00x | 0 | yes |
| filter-as-you-type | 1 | blend | 17612 | 17300–19201 | 2.55x | 3048 | 74.34x | 0 | yes |
| filter-as-you-type | 1 | compose | 11200 | 10500–12400 | 1.62x | 654 | 15.95x | 11 | yes |
| filter-as-you-type | 1 | fusion (workaround) | 26228 | 25150–30512 | 3.80x | 2353 | 57.39x | 1 | yes |
| filter-as-you-type | 1 | fusion-charm (workaround) | 25159 | 24500–27501 | 3.65x | 2387 | 58.22x | 1 | yes |
| filter-as-you-type | 1 | react | 23100 | 21300–24900 | 3.35x | 3 | 0.07x | 0 | yes |
| filter-as-you-type | 1 | react-reflex | 23400 | 22600–23902 | 3.39x | 1151 | 28.07x | 5 | yes |
| filter-as-you-type | 1 | react-upstream | 23804 | 23055–25405 | 3.45x | 3 | 0.07x | 2 | yes |
| filter-as-you-type | 1 | roact | 12400 | 11400–13000 | 1.80x | 492 | 12.00x | 1 | yes |
| filter-as-you-type | 1 | seam | 25800 | 23900–26396 | 3.74x | 3845 | 93.78x | 1 | yes |
| filter-as-you-type | 1 | signals | 8400 | 7200–8800 | 1.22x | 52 | 1.27x | 0 | yes |
| filter-as-you-type | 1 | vide | 12800 | 11700–13400 | 1.86x | 960 | 23.41x | 1 | yes |
| theme-propagation | 3 | plain | 101005 | 99500–104411 | 1.00x | 49 | 1.00x | 8 | yes |
| theme-propagation | 3 | blend | 99625 | 99100–106701 | 0.99x | 2070 | 42.24x | 8 | yes |
| theme-propagation | 3 | compose | 104402 | 103710–114200 | 1.03x | 447 | 9.12x | 3 | yes |
| theme-propagation | 3 | fusion | 105482 | 102932–126329 | 1.04x | 875 | 17.86x | 0 | yes |
| theme-propagation | 3 | fusion-charm | 103603 | 102901–104802 | 1.03x | 877 | 17.90x | 0 | yes |
| theme-propagation | 3 | react | 108249 | 107304–109502 | 1.07x | 2020 | 41.22x | 0 | yes |
| theme-propagation | 3 | react-reflex | 98404 | 98200–101121 | 0.97x | 2036 | 41.55x | 8 | yes |
| theme-propagation | 3 | react-upstream | 109011 | 107649–136594 | 1.08x | 2028 | 41.39x | 8 | yes |
| theme-propagation | 3 | roact | 104912 | 103804–105500 | 1.04x | 3278 | 66.90x | 1 | yes |
| theme-propagation | 3 | seam | 99815 | 99701–100505 | 0.99x | 3477 | 70.96x | 1 | yes |
| theme-propagation | 3 | signals | 106900 | 105103–126115 | 1.06x | 904 | 18.45x | 0 | yes |
| theme-propagation | 3 | vide | 104503 | 102602–105801 | 1.03x | 606 | 12.37x | 0 | yes |
| hud-per-frame | 1 | plain | 3400 | 3200–3700 | 1.00x | 3 | 1.00x | 0 | yes |
| hud-per-frame | 1 | blend | 7400 | 7000–8420 | 2.18x | 76 | 25.33x | 0 | yes |
| hud-per-frame | 1 | compose | 6500 | 5200–6500 | 1.91x | 32 | 10.67x | 2 | yes |
| hud-per-frame | 1 | fusion | 15900 | 15601–16300 | 4.68x | 53 | 17.67x | 0 | yes |
| hud-per-frame | 1 | fusion-charm | 19100 | 19000–19200 | 5.62x | 94 | 31.33x | 4 | yes |
| hud-per-frame | 1 | react | 6100 | 6000–6600 | 1.79x | 30 | 9.83x | 0 | yes |
| hud-per-frame | 1 | react-reflex | 10400 | 10000–12500 | 3.06x | 61 | 20.33x | 0 | yes |
| hud-per-frame | 1 | react-upstream | 6200 | 5900–6400 | 1.82x | 34 | 11.33x | 0 | yes |
| hud-per-frame | 1 | roact | 7000 | 6000–7400 | 2.06x | 62 | 20.50x | 0 | yes |
| hud-per-frame | 1 | seam | 15300 | 14300–15602 | 4.50x | 168 | 56.17x | 0 | yes |
| hud-per-frame | 1 | signals | 9200 | 8500–9300 | 2.71x | 74 | 24.67x | 0 | yes |
| hud-per-frame | 1 | vide | 12300 | 11100–13100 | 3.62x | 26 | 8.50x | 0 | yes |
| teardown-under-load | 1 | plain | 40200 | 38400–57900 | 1.00x | 13 | 1.00x | 1 | yes |
| teardown-under-load | 1 | blend | 62007 | 59701–66901 | 1.54x | 16 | 1.23x | 0 | yes |
| teardown-under-load | 1 | compose | 50903 | 49501–65800 | 1.27x | 17 | 1.31x | 11 | yes |
| teardown-under-load | 1 | fusion | 75400 | 68103–79920 | 1.88x | 7 | 0.54x | 1 | yes |
| teardown-under-load | 1 | fusion-charm | 73100 | 66304–75900 | 1.82x | 8 | 0.62x | 0 | yes |
| teardown-under-load | 1 | react | 65906 | 62108–68119 | 1.64x | 1079 | 83.00x | 0 | yes |
| teardown-under-load | 1 | react-reflex | 68134 | 65049–72465 | 1.69x | 1073 | 82.54x | 0 | yes |
| teardown-under-load | 1 | react-upstream | 64703 | 63000–65800 | 1.61x | 1071 | 82.38x | 0 | yes |
| teardown-under-load | 1 | roact | 55904 | 55105–58303 | 1.39x | 80 | 6.15x | 0 | yes |
| teardown-under-load | 1 | seam | 72023 | 64701–73705 | 1.79x | 1 | 0.08x | 0 | yes |
| teardown-under-load | 1 | signals | 55503 | 51802–59503 | 1.38x | 15 | 1.15x | 0 | yes |
| teardown-under-load | 1 | vide | 51807 | 50200–61868 | 1.29x | 15 | 1.15x | 1 | yes |
| open-close-retention | 1 | plain | 65442 | 65205–67501 | 1.00x | 13 | 1.00x | 0 | yes |
| open-close-retention | 1 | blend | 122652 | 121999–124303 | 1.87x | 9 | 0.69x | 1 | yes |
| open-close-retention | 1 | compose | 87901 | 87203–92600 | 1.34x | 17 | 1.31x | 3 | yes |
| open-close-retention | 1 | fusion | 140875 | 138201–142350 | 2.15x | 6 | 0.46x | 1 | yes |
| open-close-retention | 1 | fusion-charm | 141801 | 139002–143327 | 2.17x | 16 | 1.23x | 9 | yes |
| open-close-retention | 1 | react | 121154 | 120800–125409 | 1.85x | 285 | 21.92x | 2 | yes |
| open-close-retention | 1 | react-reflex | 133204 | 129404–142235 | 2.04x | 286 | 22.04x | 0 | yes |
| open-close-retention | 1 | react-upstream | 123734 | 121807–125987 | 1.89x | 293 | 22.54x | 0 | yes |
| open-close-retention | 1 | roact | 110822 | 108034–112775 | 1.69x | 31 | 2.38x | 1 | yes |
| open-close-retention | 1 | seam | 133204 | 131933–134602 | 2.04x | 10 | 0.77x | 7 | yes |
| open-close-retention | 1 | signals | 93193 | 92327–94133 | 1.42x | 14 | 1.08x | 0 | yes |
| open-close-retention | 1 | vide | 95104 | 94346–96104 | 1.45x | 6 | 0.46x | 0 | yes |
| tree-expand-collapse | 1 | plain | 8400 | 8200–9004 | 1.00x | 58 | 1.00x | 0 | yes |
| tree-expand-collapse | 1 | blend | 21613 | 19700–22311 | 2.57x | 801 | 13.81x | 0 | yes |
| tree-expand-collapse | 1 | compose | 12600 | 12334–14102 | 1.50x | 50 | 0.86x | 0 | yes |
| tree-expand-collapse | 1 | fusion (workaround) | 25501 | 23700–29000 | 3.04x | 166 | 2.86x | 1 | yes |
| tree-expand-collapse | 1 | fusion-charm (workaround) | 25003 | 21202–25803 | 2.98x | 160 | 2.76x | 1 | yes |
| tree-expand-collapse | 1 | react | 20700 | 19200–21400 | 2.46x | 4 | 0.07x | 2 | yes |
| tree-expand-collapse | 1 | react-reflex | 21326 | 20400–24300 | 2.54x | 621 | 10.71x | 4 | yes |
| tree-expand-collapse | 1 | react-upstream | 21200 | 20300–22400 | 2.52x | 0 | 0.02x | 0 | yes |
| tree-expand-collapse | 1 | roact | 12900 | 10900–13200 | 1.54x | 39 | 0.67x | 1 | yes |
| tree-expand-collapse | 1 | seam | 28200 | 25800–29019 | 3.36x | 149 | 2.57x | 1 | yes |
| tree-expand-collapse | 1 | signals | 9700 | 8900–10000 | 1.15x | 38 | 0.66x | 0 | yes |
| tree-expand-collapse | 1 | vide | 14200 | 13300–14700 | 1.69x | 79 | 1.36x | 0 | yes |
| form-validation | 1 | plain | 9201 | 8800–9700 | 1.00x | 13 | 1.00x | 1 | yes |
| form-validation | 1 | blend | 11100 | 10000–19100 | 1.21x | 202 | 15.54x | 0 | yes |
| form-validation | 1 | compose | 11304 | 11000–11801 | 1.23x | 85 | 6.54x | 3 | yes |
| form-validation | 1 | fusion | 13700 | 12600–14900 | 1.49x | 119 | 9.15x | 0 | yes |
| form-validation | 1 | fusion-charm | 13900 | 12802–15501 | 1.51x | 156 | 12.00x | 1 | yes |
| form-validation | 1 | react | 12800 | 11200–13600 | 1.39x | 70 | 5.38x | 0 | yes |
| form-validation | 1 | react-reflex | 13600 | 13200–14000 | 1.48x | 72 | 5.54x | 0 | yes |
| form-validation | 1 | react-upstream | 13601 | 13300–14901 | 1.48x | 62 | 4.77x | 0 | yes |
| form-validation | 1 | roact | 12600 | 11800–13700 | 1.37x | 157 | 12.08x | 0 | yes |
| form-validation | 1 | seam | 15801 | 15700–16500 | 1.72x | 349 | 26.85x | 1 | yes |
| form-validation | 1 | signals | 11701 | 10100–12700 | 1.27x | 156 | 12.00x | 1 | yes |
| form-validation | 1 | vide | 14200 | 12600–15406 | 1.54x | 60 | 4.62x | 0 | yes |
| table-sort-filter | 1 | plain | 17100 | 16600–17828 | 1.00x | 89 | 1.00x | 1 | yes |
| table-sort-filter | 1 | blend | 36705 | 35806–43700 | 2.15x | 6106 | 68.61x | 0 | yes |
| table-sort-filter | 1 | compose | 26500 | 25003–27502 | 1.55x | 1356 | 15.24x | 19 | yes |
| table-sort-filter | 1 | fusion (workaround) | 60404 | 51106–67201 | 3.53x | 4503 | 50.60x | 1 | yes |
| table-sort-filter | 1 | fusion-charm (workaround) | 52257 | 48113–62911 | 3.06x | 4586 | 51.53x | 1 | yes |
| table-sort-filter | 1 | react | 78941 | 77135–83713 | 4.62x | 2993 | 33.63x | 2 | yes |
| table-sort-filter | 1 | react-reflex | 75450 | 75100–78422 | 4.41x | 2992 | 33.62x | 0 | yes |
| table-sort-filter | 1 | react-upstream | 81001 | 79702–91700 | 4.74x | 2993 | 33.63x | 2 | yes |
| table-sort-filter | 1 | roact | 24607 | 24100–25903 | 1.44x | 1011 | 11.36x | 0 | yes |
| table-sort-filter | 1 | seam | 60031 | 54800–64040 | 3.51x | 7776 | 87.37x | 1 | yes |
| table-sort-filter | 1 | signals | 17300 | 17100–19404 | 1.01x | 77 | 0.87x | 1 | yes |
| table-sort-filter | 1 | vide | 27900 | 27126–33300 | 1.63x | 1914 | 21.51x | 0 | yes |
| library-load | 1 | plain | 61 | 60–81 | 1.00x | 0 | 1.00x | 0 | yes |
| library-load | 1 | blend | 899 | 881–919 | 14.65x | 459 | 459.00x | 465 | yes |
| library-load | 1 | compose | 778 | 732–1152 | 12.67x | 65 | 65.00x | 64 | yes |
| library-load | 1 | fusion | 16283 | 14688–17638 | 265.19x | 264 | 264.00x | 262 | yes |
| library-load | 1 | fusion-charm | 17029 | 16045–17825 | 277.35x | 317 | 317.00x | 316 | yes |
| library-load | 1 | react | 17026 | 15788–50153 | 277.29x | 1825 | 1825.00x | 1824 | yes |
| library-load | 1 | react-reflex | 34376 | 32703–65792 | 559.87x | 1983 | 1983.00x | 1970 | yes |
| library-load | 1 | react-upstream | 16409 | 15295–49808 | 267.25x | 1994 | 1994.00x | 2001 | yes |
| library-load | 1 | roact | 588 | 546–780 | 9.57x | 152 | 152.00x | 150 | yes |
| library-load | 1 | seam | 16422 | 15861–18271 | 267.47x | 242 | 242.00x | 239 | yes |
| library-load | 1 | signals | 311 | 275–395 | 5.07x | 42 | 42.00x | 33 | yes |
| library-load | 1 | vide | 472 | 437–692 | 7.69x | 147 | 147.00x | 146 | yes |
| rows-append-1000 | 1 | plain | 145846 | 144857–148006 | 1.00x | 3665 | 1.00x | 1 | yes |
| rows-append-1000 | 1 | blend | 232927 | 225611–245750 | 1.60x | 38441 | 10.49x | 0 | yes |
| rows-append-1000 | 1 | compose | 175419 | 166644–179300 | 1.20x | 9976 | 2.72x | 12 | yes |
| rows-append-1000 | 1 | fusion | 322320 | 308013–325802 | 2.21x | 20833 | 5.68x | 0 | yes |
| rows-append-1000 | 1 | fusion-charm | 334908 | 321029–358408 | 2.30x | 28561 | 7.79x | 0 | yes |
| rows-append-1000 | 1 | react | 220914 | 217258–223409 | 1.51x | 18500 | 5.05x | 160 | yes |
| rows-append-1000 | 1 | react-reflex | 233901 | 226339–274211 | 1.60x | 19940 | 5.44x | 0 | yes |
| rows-append-1000 | 1 | react-upstream | 226953 | 221115–265573 | 1.56x | 18148 | 4.95x | 0 | yes |
| rows-append-1000 | 1 | roact | 188705 | 170709–198034 | 1.29x | 26879 | 7.33x | 8294 | yes |
| rows-append-1000 | 1 | seam | 255341 | 252295–311367 | 1.75x | 46202 | 12.61x | 0 | yes |
| rows-append-1000 | 1 | signals | 177627 | 157806–183620 | 1.22x | 17253 | 4.71x | 0 | yes |
| rows-append-1000 | 1 | vide | 170610 | 161733–206677 | 1.17x | 10440 | 2.85x | 8 | yes |
| rows-clear | 1 | plain | 20801 | 20602–21305 | 1.00x | 1251 | 1.00x | 1 | yes |
| rows-clear | 1 | blend | 42080 | 40463–42734 | 2.02x | 4025 | 3.22x | 0 | yes |
| rows-clear | 1 | compose | 29704 | 29000–29800 | 1.43x | 1809 | 1.45x | 13 | yes |
| rows-clear | 1 | fusion | 59105 | 57906–59806 | 2.84x | 3433 | 2.74x | 8 | yes |
| rows-clear | 1 | fusion-charm | 55831 | 52100–58831 | 2.68x | 7328 | 5.86x | 0 | yes |
| rows-clear | 1 | react | 28400 | 27830–30574 | 1.37x | 4464 | 3.57x | 0 | yes |
| rows-clear | 1 | react-reflex | 31900 | 30408–33804 | 1.53x | 6650 | 5.32x | 57 | yes |
| rows-clear | 1 | react-upstream | 30309 | 28600–30700 | 1.46x | 4471 | 3.57x | 0 | yes |
| rows-clear | 1 | roact | 29200 | 29100–29804 | 1.40x | 4197 | 3.35x | 0 | yes |
| rows-clear | 1 | seam | 54000 | 42300–57748 | 2.60x | 9115 | 7.29x | 1 | yes |
| rows-clear | 1 | signals | 26016 | 25452–26900 | 1.25x | 4378 | 3.50x | 1 | yes |
| rows-clear | 1 | vide | 24000 | 23300–25800 | 1.15x | 1612 | 1.29x | 8 | yes |
| rows-create-1000 | 1 | plain | 143700 | 141801–144346 | 1.00x | 1851 | 1.00x | 7 | yes |
| rows-create-1000 | 1 | blend | 207805 | 203404–213423 | 1.45x | 19441 | 10.50x | 2 | yes |
| rows-create-1000 | 1 | compose | 165809 | 162707–185425 | 1.15x | 5064 | 2.74x | 5 | yes |
| rows-create-1000 | 1 | fusion | 223514 | 217235–246216 | 1.56x | 10627 | 5.74x | 1 | yes |
| rows-create-1000 | 1 | fusion-charm | 223305 | 213537–237205 | 1.55x | 14532 | 7.85x | 0 | yes |
| rows-create-1000 | 1 | react | 203215 | 194800–261920 | 1.41x | 8639 | 4.67x | 0 | yes |
| rows-create-1000 | 1 | react-reflex | 210812 | 197418–216530 | 1.47x | 9580 | 5.18x | 80 | yes |
| rows-create-1000 | 1 | react-upstream | 207401 | 201554–207923 | 1.44x | 8630 | 4.66x | 0 | yes |
| rows-create-1000 | 1 | roact | 181918 | 165971–187009 | 1.27x | 13588 | 7.34x | 4190 | yes |
| rows-create-1000 | 1 | seam | 229806 | 215811–243514 | 1.60x | 23561 | 12.73x | 0 | yes |
| rows-create-1000 | 1 | signals | 156605 | 151300–166866 | 1.09x | 9066 | 4.90x | 8 | yes |
| rows-create-1000 | 1 | vide | 167808 | 161309–168988 | 1.17x | 4948 | 2.67x | 0 | yes |
| rows-create-10000 | 1 | plain | 1696137 | 1672529–1757502 | 1.00x | 17006 | 1.00x | 0 | yes |
| rows-create-10000 | 1 | blend | 2627002 | 2510681–2970210 | 1.55x | 189210 | 11.13x | 0 | yes |
| rows-create-10000 | 1 | compose | 2096518 | 1996441–2097091 | 1.24x | 50252 | 2.95x | 13 | yes |
| rows-create-10000 | 1 | fusion | 5976245 | 5969004–6087033 | 3.52x | 105266 | 6.19x | 100 | yes |
| rows-create-10000 | 1 | fusion-charm | 5913197 | 5890960–6048770 | 3.49x | 142490 | 8.38x | 0 | yes |
| rows-create-10000 | 1 | react | 4733215 | 4602204–4992973 | 2.79x | 83766 | 4.93x | 846 | yes |
| rows-create-10000 | 1 | react-reflex | 4920899 | 4593936–4979357 | 2.90x | 94344 | 5.55x | 928 | yes |
| rows-create-10000 | 1 | react-upstream | 4550091 | 4492842–4811006 | 2.68x | 85402 | 5.02x | 476 | yes |
| rows-create-10000 | 1 | roact | 2119880 | 2116600–2130055 | 1.25x | 134075 | 7.88x | 41196 | yes |
| rows-create-10000 | 1 | seam | 2895376 | 2623090–3016001 | 1.71x | 236710 | 13.92x | 16 | yes |
| rows-create-10000 | 1 | signals | 1954446 | 1853935–2133164 | 1.15x | 89450 | 5.26x | 9 | yes |
| rows-create-10000 | 1 | vide | 1900743 | 1888318–2041578 | 1.12x | 48522 | 2.85x | 0 | yes |
| rows-remove-one | 1 | plain | 300 | 300–400 | 1.00x | 1421 | 1.00x | 1 | yes |
| rows-remove-one | 1 | blend | 1600 | 1400–1600 | 5.33x | 18349 | 12.91x | 9 | yes |
| rows-remove-one | 1 | compose | 1000 | 900–1200 | 3.33x | 4419 | 3.11x | 12 | yes |
| rows-remove-one | 1 | fusion (workaround) | 34600 | 34300–35708 | 115.33x | 10985 | 7.73x | 2 | yes |
| rows-remove-one | 1 | fusion-charm (workaround) | 33100 | 32902–35107 | 110.33x | 14914 | 10.50x | 2 | yes |
| rows-remove-one | 1 | react | 14100 | 13400–16412 | 47.00x | 13161 | 9.26x | 0 | yes |
| rows-remove-one | 1 | react-reflex | 21101 | 17100–21900 | 70.34x | 14127 | 9.94x | 65 | yes |
| rows-remove-one | 1 | react-upstream | 15700 | 13400–17000 | 52.33x | 13144 | 9.25x | 0 | yes |
| rows-remove-one | 1 | roact | 7800 | 7400–8900 | 26.00x | 13823 | 9.73x | 4209 | yes |
| rows-remove-one | 1 | seam | 10300 | 9602–11049 | 34.33x | 23113 | 16.27x | 1 | yes |
| rows-remove-one | 1 | signals | 1900 | 1800–2100 | 6.33x | 8645 | 6.08x | 17 | yes |
| rows-remove-one | 1 | vide | 1400 | 1200–1800 | 4.67x | 4561 | 3.21x | 0 | yes |
| rows-swap | 1 | plain | 100 | 100–100 | 1.00x | 1861 | 1.00x | 0 | yes |
| rows-swap | 1 | blend | 800 | 500–800 | 8.00x | 18802 | 10.10x | 8 | yes |
| rows-swap | 1 | compose | 100 | 100–100 | 1.00x | 4868 | 2.62x | 5 | yes |
| rows-swap | 1 | fusion | 32401 | 31300–33105 | 324.01x | 10007 | 5.38x | 9 | yes |
| rows-swap | 1 | fusion-charm | 31100 | 30333–31902 | 311.00x | 14251 | 7.66x | 1 | yes |
| rows-swap | 1 | react | 23100 | 22700–24104 | 231.00x | 9846 | 5.29x | 0 | yes |
| rows-swap | 1 | react-reflex | 26000 | 25100–27900 | 260.00x | 10834 | 5.82x | 56 | yes |
| rows-swap | 1 | react-upstream | 22601 | 22100–23100 | 226.01x | 9894 | 5.32x | 0 | yes |
| rows-swap | 1 | roact | 2300 | 2000–2500 | 23.00x | 13379 | 7.19x | 4012 | yes |
| rows-swap | 1 | seam | 9100 | 7100–9600 | 91.00x | 23536 | 12.65x | 0 | yes |
| rows-swap | 1 | signals | 700 | 600–700 | 7.00x | 9089 | 4.88x | 8 | yes |
| rows-swap | 1 | vide | 100 | 100–400 | 1.00x | 4980 | 2.68x | 0 | yes |
| rows-update-every-10th | 1 | plain | 3902 | 3750–4054 | 1.00x | 1420 | 1.00x | 8 | yes |
| rows-update-every-10th | 1 | blend | 3900 | 3700–4000 | 1.00x | 18779 | 13.22x | 1 | yes |
| rows-update-every-10th | 1 | compose | 3800 | 3600–4600 | 0.97x | 4490 | 3.16x | 8 | yes |
| rows-update-every-10th | 1 | fusion | 4000 | 3800–4100 | 1.03x | 9999 | 7.04x | 0 | yes |
| rows-update-every-10th | 1 | fusion-charm | 4400 | 4300–4402 | 1.13x | 13903 | 9.79x | 1 | yes |
| rows-update-every-10th | 1 | react | 4000 | 3800–4200 | 1.03x | 8647 | 6.09x | 24 | yes |
| rows-update-every-10th | 1 | react-reflex | 5701 | 5500–7603 | 1.46x | 9556 | 6.73x | 80 | yes |
| rows-update-every-10th | 1 | react-upstream | 4200 | 3806–4600 | 1.08x | 8294 | 5.84x | 104 | yes |
| rows-update-every-10th | 1 | roact | 4200 | 3900–4205 | 1.08x | 13406 | 9.44x | 1 | yes |
| rows-update-every-10th | 1 | seam | 10300 | 8354–11104 | 2.64x | 24039 | 16.93x | 1 | yes |
| rows-update-every-10th | 1 | signals | 4000 | 3700–4200 | 1.03x | 8786 | 6.19x | 0 | yes |
| rows-update-every-10th | 1 | vide | 4105 | 3700–5014 | 1.05x | 4652 | 3.28x | 8 | yes |

## Lane workarounds

These rows pass parity with a lane workaround in place of a library mechanism. The results table marks each one with `(workaround)`. Each note states what the row measures. The summary includes these rows.

- `fusion` on `keyed-prepend`, `keyed-insert`, `filter-as-you-type`, `tree-expand-collapse`, `table-sort-filter`, `rows-remove-one`: At the pinned release, ForPairs and ForValues can give a removed key's scope to a retained key (dphfox/Fusion#397). The lane keeps a map from each row to its Instance. It builds each row Instance in a row scope that the lane owns, and destroys that scope when the row leaves the list. ForPairs and ForValues only map a row to its cached Instance. This result measures Fusion plus the lane's identity cache, not the collection diffing of Fusion alone.
- `fusion-charm` on `keyed-prepend`, `keyed-insert`, `filter-as-you-type`, `tree-expand-collapse`, `table-sort-filter`, `rows-remove-one`: At the pinned release, ForPairs and ForValues can give a removed key's scope to a retained key (dphfox/Fusion#397). The lane keeps a map from each row to its Instance. It builds each row Instance in a row scope that the lane owns, and destroys that scope when the row leaves the list. ForPairs and ForValues only map a row to its cached Instance. This result measures Fusion plus the lane's identity cache, not the collection diffing of Fusion alone.


## Summary

The summary treats Luau time and retained heap alike. Each geometric mean divides a lane's median by the plain median of the same workload. Lanes support different workloads, so compare a geometric mean only together with its measured count. Every measured workload enters the geometric means. A ratio counts a time below 1 us as 1 us and a heap below 1 KiB as 1 KiB.

The shared columns use only the workloads that every lane measured: 29 for time (`update-leaf`, `update-batched`, `update-repeated`, `branch-swap`, `keyed-prepend`, `keyed-insert`, `keyed-shuffle`, `events`, `status-panel`, `scene-3d`, `derived-diamond`, `derived-chain-100`, `derived-fan-in-1000`, `filter-as-you-type`, `theme-propagation`, `hud-per-frame`, `teardown-under-load`, `open-close-retention`, `tree-expand-collapse`, `form-validation`, `table-sort-filter`, `library-load`, `rows-append-1000`, `rows-clear`, `rows-create-1000`, `rows-create-10000`, `rows-remove-one`, `rows-swap`, `rows-update-every-10th`) and 29 for heap (`update-leaf`, `update-batched`, `update-repeated`, `branch-swap`, `keyed-prepend`, `keyed-insert`, `keyed-shuffle`, `events`, `status-panel`, `scene-3d`, `derived-diamond`, `derived-chain-100`, `derived-fan-in-1000`, `filter-as-you-type`, `theme-propagation`, `hud-per-frame`, `teardown-under-load`, `open-close-retention`, `tree-expand-collapse`, `form-validation`, `table-sort-filter`, `library-load`, `rows-append-1000`, `rows-clear`, `rows-create-1000`, `rows-create-10000`, `rows-remove-one`, `rows-swap`, `rows-update-every-10th`).

| Lane | Measured | Geometric mean time / plain | Geometric mean heap / plain | Shared workloads, time / plain | Shared workloads, heap / plain |
| --- | ---: | ---: | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x | 1.00x | 1.00x |
| blend | 30 | 2.20x | 14.48x | 2.18x | 14.27x |
| compose | 30 | 1.61x | 5.23x | 1.58x | 5.21x |
| fusion | 30 | 5.14x | 8.46x | 5.00x | 8.31x |
| fusion-charm | 30 | 4.78x | 10.53x | 4.64x | 10.42x |
| react | 29 | 3.91x | 6.91x | 3.91x | 6.91x |
| react-reflex | 29 | 4.32x | 13.86x | 4.32x | 13.86x |
| react-upstream | 29 | 3.98x | 7.21x | 3.98x | 7.21x |
| roact | 29 | 2.24x | 7.49x | 2.24x | 7.49x |
| seam | 30 | 4.08x | 14.59x | 4.04x | 14.14x |
| signals | 29 | 1.74x | 4.26x | 1.74x | 4.26x |
| vide | 30 | 1.88x | 4.46x | 1.85x | 4.45x |
