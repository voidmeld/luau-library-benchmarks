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
| Harness revision | `cf522d6` |
| Date | 2026-12-09 |

## Results

| Workload | Iterations | Lane | Luau time (us) | Time range (us) | / plain | Heap (KiB) | / plain | Teardown (KiB) | Same tree as plain |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| update-leaf | 20 | plain | 2600 | 2200–3100 | 1.00x | 50 | 1.00x | 0 | yes |
| update-leaf | 20 | blend | 3000 | 2600–3800 | 1.15x | 765 | 15.30x | 1 | yes |
| update-leaf | 20 | compose | 3200 | 2600–3300 | 1.23x | 98 | 1.96x | 2 | yes |
| update-leaf | 20 | fusion | 3000 | 3000–3100 | 1.15x | 52 | 1.04x | 0 | yes |
| update-leaf | 20 | fusion-charm | 3100 | 2900–3800 | 1.19x | 61 | 1.22x | 0 | yes |
| update-leaf | 20 | react | 3000 | 2400–3100 | 1.15x | 347 | 6.94x | 0 | yes |
| update-leaf | 20 | react-reflex | 2800 | 2800–3400 | 1.08x | 293 | 5.86x | 0 | yes |
| update-leaf | 20 | react-upstream | 3200 | 2900–4100 | 1.23x | 284 | 5.68x | 0 | yes |
| update-leaf | 20 | roact | 2900 | 2200–3100 | 1.12x | 458 | 9.16x | 0 | yes |
| update-leaf | 20 | seam | 3400 | 3100–3900 | 1.31x | 49 | 0.98x | 0 | yes |
| update-leaf | 20 | signals | 2700 | 2400–3500 | 1.04x | 51 | 1.02x | 1 | yes |
| update-leaf | 20 | vide | 3200 | 3000–3400 | 1.23x | 0 | 0.02x | 1 | yes |
| update-batched | 20 | plain | 7300 | 7100–7800 | 1.00x | 28 | 1.00x | 0 | yes |
| update-batched | 20 | blend | 14800 | 13402–15806 | 2.03x | 925 | 33.04x | 0 | yes |
| update-batched | 20 | compose | 10539 | 9600–11300 | 1.44x | 387 | 13.82x | 3 | yes |
| update-batched | 20 | fusion | 23000 | 20303–23100 | 3.15x | 501 | 17.89x | 1 | yes |
| update-batched | 20 | fusion-charm | 38503 | 35606–40103 | 5.27x | 1093 | 39.04x | 0 | yes |
| update-batched | 20 | react | 12400 | 10002–13900 | 1.70x | 533 | 19.04x | 0 | yes |
| update-batched | 20 | react-reflex | 22501 | 18527–23923 | 3.08x | 794 | 28.36x | 8 | yes |
| update-batched | 20 | react-upstream | 11800 | 10500–13111 | 1.62x | 468 | 16.71x | 0 | yes |
| update-batched | 20 | roact | 12501 | 10000–12800 | 1.71x | 866 | 30.93x | 0 | yes |
| update-batched | 20 | seam | 19100 | 18709–21100 | 2.62x | 1848 | 66.00x | 0 | yes |
| update-batched | 20 | signals | 12000 | 11300–12800 | 1.64x | 605 | 21.61x | 1 | yes |
| update-batched | 20 | vide | 11500 | 11000–12600 | 1.58x | 334 | 11.93x | 0 | yes |
| update-repeated | 10 | plain | 150 | 100–200 | 1.00x | 2 | 1.00x | 0 | yes |
| update-repeated | 10 | blend | 3100 | 2801–3450 | 20.67x | 8 | 4.00x | 1 | yes |
| update-repeated | 10 | compose | 500 | 300–700 | 3.33x | 7 | 3.50x | 3 | yes |
| update-repeated | 10 | fusion | 22507 | 20903–23624 | 150.05x | 12 | 6.00x | 0 | yes |
| update-repeated | 10 | fusion-charm | 1350 | 1250–1550 | 9.00x | 14 | 7.00x | 0 | yes |
| update-repeated | 10 | react | 6200 | 5800–7000 | 41.33x | 0 | 0.50x | 0 | yes |
| update-repeated | 10 | react-reflex | 800 | 600–1000 | 5.33x | 0 | 0.50x | 0 | yes |
| update-repeated | 10 | react-upstream | 6400 | 5200–7200 | 42.67x | 1 | 0.50x | 8 | yes |
| update-repeated | 10 | roact | 7001 | 6300–7100 | 46.67x | 5 | 2.50x | 0 | yes |
| update-repeated | 10 | seam | 1600 | 1200–1900 | 10.67x | 11 | 5.50x | 0 | yes |
| update-repeated | 10 | signals | 800 | 750–950 | 5.33x | 5 | 2.50x | 0 | yes |
| update-repeated | 10 | vide | 850 | 700–900 | 5.67x | 3 | 1.50x | 0 | yes |
| branch-swap | 20 | plain | 24700 | 24500–25410 | 1.00x | 2 | 1.00x | 1 | yes |
| branch-swap | 20 | blend | 29504 | 28309–31939 | 1.19x | 35 | 17.50x | 0 | yes |
| branch-swap | 20 | compose | 27628 | 25909–30503 | 1.12x | 7 | 3.50x | 2 | yes |
| branch-swap | 20 | fusion | 28700 | 26900–29000 | 1.16x | 5 | 2.50x | 1 | yes |
| branch-swap | 20 | fusion-charm | 30600 | 28010–33200 | 1.24x | 7 | 3.50x | 1 | yes |
| branch-swap | 20 | react | 29315 | 27859–30631 | 1.19x | 11 | 5.50x | 0 | yes |
| branch-swap | 20 | react-reflex | 29200 | 28700–31903 | 1.18x | 11 | 5.50x | 1 | yes |
| branch-swap | 20 | react-upstream | 29701 | 28401–30960 | 1.20x | 11 | 5.50x | 1 | yes |
| branch-swap | 20 | roact | 27200 | 26131–27900 | 1.10x | 23 | 11.50x | 14 | yes |
| branch-swap | 20 | seam | 28200 | 27101–29714 | 1.14x | 19 | 9.50x | 0 | yes |
| branch-swap | 20 | signals | 24809 | 24707–25900 | 1.00x | 13 | 6.50x | 8 | yes |
| branch-swap | 20 | vide | 27304 | 26600–29702 | 1.11x | 6 | 3.00x | 1 | yes |
| keyed-prepend | 10 | plain | 3000 | 2550–3550 | 1.00x | 57 | 1.00x | 1 | yes |
| keyed-prepend | 10 | blend | 7201 | 5900–8850 | 2.40x | 1702 | 29.86x | 0 | yes |
| keyed-prepend | 10 | compose | 5300 | 4900–6300 | 1.77x | 495 | 8.68x | 11 | yes |
| keyed-prepend | 10 | fusion (workaround) | 20900 | 18500–21700 | 6.97x | 1500 | 26.32x | 1 | yes |
| keyed-prepend | 10 | fusion-charm (workaround) | 19606 | 19102–21300 | 6.54x | 1494 | 26.21x | 1 | yes |
| keyed-prepend | 10 | react | 13200 | 12000–14102 | 4.40x | 782 | 13.72x | 0 | yes |
| keyed-prepend | 10 | react-reflex | 12900 | 12600–14227 | 4.30x | 785 | 13.77x | 0 | yes |
| keyed-prepend | 10 | react-upstream | 13500 | 12100–15400 | 4.50x | 777 | 13.63x | 0 | yes |
| keyed-prepend | 10 | roact | 7300 | 6601–8106 | 2.43x | 365 | 6.40x | 0 | yes |
| keyed-prepend | 10 | seam | 14701 | 14100–16118 | 4.90x | 2420 | 42.46x | 0 | yes |
| keyed-prepend | 10 | signals | 3200 | 2900–3566 | 1.07x | 74 | 1.30x | 8 | yes |
| keyed-prepend | 10 | vide | 7050 | 6600–8702 | 2.35x | 643 | 11.28x | 1 | yes |
| keyed-insert | 10 | plain | 2450 | 2300–2950 | 1.00x | 65 | 1.00x | 1 | yes |
| keyed-insert | 10 | blend | 6000 | 5000–7102 | 2.45x | 1710 | 26.31x | 0 | yes |
| keyed-insert | 10 | compose | 4600 | 3400–5000 | 1.88x | 480 | 7.38x | 15 | yes |
| keyed-insert | 10 | fusion (workaround) | 17900 | 17100–19419 | 7.31x | 1500 | 23.08x | 1 | yes |
| keyed-insert | 10 | fusion-charm (workaround) | 17000 | 16400–19501 | 6.94x | 1503 | 23.12x | 0 | yes |
| keyed-insert | 10 | react | 11600 | 9300–12406 | 4.73x | 803 | 12.35x | 0 | yes |
| keyed-insert | 10 | react-reflex | 12400 | 11100–15747 | 5.06x | 804 | 12.37x | 0 | yes |
| keyed-insert | 10 | react-upstream | 11100 | 10110–12200 | 4.53x | 811 | 12.48x | 1 | yes |
| keyed-insert | 10 | roact | 6300 | 5700–7100 | 2.57x | 364 | 5.60x | 0 | yes |
| keyed-insert | 10 | seam | 13102 | 12601–14218 | 5.35x | 2436 | 37.48x | 0 | yes |
| keyed-insert | 10 | signals | 2550 | 2502–2954 | 1.04x | 67 | 1.03x | 1 | yes |
| keyed-insert | 10 | vide | 5300 | 4700–6708 | 2.16x | 626 | 9.63x | 0 | yes |
| keyed-shuffle | 10 | plain | 2250 | 2100–2800 | 1.00x | 116 | 1.00x | 0 | yes |
| keyed-shuffle | 10 | blend | 4450 | 3850–4800 | 1.98x | 1632 | 14.07x | 0 | yes |
| keyed-shuffle | 10 | compose | 4300 | 3800–5400 | 1.91x | 499 | 4.30x | 11 | yes |
| keyed-shuffle | 10 | fusion | 18200 | 16601–22000 | 8.09x | 1384 | 11.93x | 1 | yes |
| keyed-shuffle | 10 | fusion-charm | 16300 | 15200–18601 | 7.24x | 1386 | 11.95x | 1 | yes |
| keyed-shuffle | 10 | react | 17293 | 16900–20100 | 7.69x | 767 | 6.61x | 0 | yes |
| keyed-shuffle | 10 | react-reflex | 19500 | 17900–20220 | 8.67x | 776 | 6.69x | 0 | yes |
| keyed-shuffle | 10 | react-upstream | 18930 | 17200–21302 | 8.41x | 840 | 7.24x | 0 | yes |
| keyed-shuffle | 10 | roact | 6800 | 6300–7601 | 3.02x | 361 | 3.11x | 1 | yes |
| keyed-shuffle | 10 | seam | 12700 | 12401–13603 | 5.64x | 2416 | 20.83x | 1 | yes |
| keyed-shuffle | 10 | signals | 2450 | 2100–2700 | 1.09x | 118 | 1.02x | 1 | yes |
| keyed-shuffle | 10 | vide | 5100 | 4300–6000 | 2.27x | 671 | 5.78x | 0 | yes |
| events | 1 | plain | 2200 | 2100–2600 | 1.00x | 1 | 1.00x | 0 | yes |
| events | 1 | blend | 2300 | 1600–2300 | 1.05x | 2 | 2.00x | 1 | yes |
| events | 1 | compose | 2000 | 1900–2600 | 0.91x | 2 | 2.00x | 2 | yes |
| events | 1 | fusion | 2800 | 2600–3100 | 1.27x | 9 | 9.00x | 0 | yes |
| events | 1 | fusion-charm | 2700 | 2200–2900 | 1.23x | 2 | 2.00x | 0 | yes |
| events | 1 | react | 2500 | 2000–3500 | 1.14x | 1 | 1.00x | 0 | yes |
| events | 1 | react-reflex | 2400 | 2201–2600 | 1.09x | 1 | 1.00x | 1 | yes |
| events | 1 | react-upstream | 2500 | 2000–2700 | 1.14x | 0 | 1.00x | 0 | yes |
| events | 1 | roact | 2200 | 2000–2500 | 1.00x | 1 | 1.00x | 0 | yes |
| events | 1 | seam | 2400 | 1400–2600 | 1.09x | 1 | 1.00x | 0 | yes |
| events | 1 | signals | 1800 | 1700–2100 | 0.82x | 1 | 1.00x | 0 | yes |
| events | 1 | vide | 4000 | 3800–4900 | 1.82x | 2 | 2.00x | 0 | yes |
| animate-many | 1 | plain | 8400 | 7700–9400 | 1.00x | 80 | 1.00x | 0 | yes |
| animate-many | 1 | blend | 18617 | 15500–20400 | 2.22x | 1771 | 22.14x | 0 | yes |
| animate-many | 1 | compose | 25800 | 23800–27510 | 3.07x | 527 | 6.59x | 1 | yes |
| animate-many | 1 | fusion | 79596 | 75333–88201 | 9.48x | 1120 | 14.00x | 0 | yes |
| animate-many | 1 | fusion-charm | 82179 | 77700–83902 | 9.78x | 1122 | 14.03x | 0 | yes |
| animate-many | 1 | react | unsupported: React and ReactRoblox do not include a spring. Adding an animation library would change what this lane measures. | — | — | — | — | — | — |
| animate-many | 1 | react-reflex | unsupported: React and ReactRoblox do not include a spring. Adding an animation library would change what this lane measures. | — | — | — | — | — | — |
| animate-many | 1 | react-upstream | unsupported: React and ReactRoblox do not include a spring. Adding an animation library would change what this lane measures. | — | — | — | — | — | — |
| animate-many | 1 | roact | unsupported: Roact does not include a spring. | — | — | — | — | — | — |
| animate-many | 1 | seam | 34101 | 28500–36385 | 4.06x | 2890 | 36.12x | 1 | yes |
| animate-many | 1 | signals | unsupported: Signals is a state library. Springs are outside its scope. | — | — | — | — | — | — |
| animate-many | 1 | vide | 28027 | 22800–29000 | 3.34x | 392 | 4.90x | 0 | yes |
| status-panel | 10 | plain | 2550 | 2450–2650 | 1.00x | 22 | 1.00x | 1 | yes |
| status-panel | 10 | blend | 3250 | 3050–3550 | 1.27x | 92 | 4.18x | 0 | yes |
| status-panel | 10 | compose | 3250 | 3000–3650 | 1.27x | 46 | 2.09x | 5 | yes |
| status-panel | 10 | fusion | 4050 | 3700–4500 | 1.59x | 79 | 3.59x | 1 | yes |
| status-panel | 10 | fusion-charm | 3950 | 3650–4318 | 1.55x | 77 | 3.50x | 0 | yes |
| status-panel | 10 | react | 4700 | 4500–4900 | 1.84x | 57 | 2.59x | 0 | yes |
| status-panel | 10 | react-reflex | 4500 | 4000–5400 | 1.76x | 60 | 2.73x | 0 | yes |
| status-panel | 10 | react-upstream | 4400 | 3700–4600 | 1.73x | 49 | 2.23x | 0 | yes |
| status-panel | 10 | roact | 3000 | 2800–3300 | 1.18x | 37 | 1.68x | 0 | yes |
| status-panel | 10 | seam | 4300 | 4000–4600 | 1.69x | 155 | 7.05x | 0 | yes |
| status-panel | 10 | signals | 2650 | 2500–2900 | 1.04x | 30 | 1.36x | 0 | yes |
| status-panel | 10 | vide | 3700 | 3500–4000 | 1.45x | 39 | 1.77x | 0 | yes |
| scene-3d | 10 | plain | 3250 | 2600–3600 | 1.00x | 19 | 1.00x | 0 | yes |
| scene-3d | 10 | blend | 5800 | 5600–7100 | 1.78x | 534 | 28.11x | 0 | yes |
| scene-3d | 10 | compose | 4200 | 3650–4550 | 1.29x | 163 | 8.58x | 3 | yes |
| scene-3d | 10 | fusion | 22404 | 21800–23700 | 6.89x | 513 | 27.00x | 0 | yes |
| scene-3d | 10 | fusion-charm | 22700 | 21600–23911 | 6.98x | 523 | 27.53x | 1 | yes |
| scene-3d | 10 | react | 4700 | 3985–5100 | 1.45x | 223 | 11.74x | 0 | yes |
| scene-3d | 10 | react-reflex | 4600 | 4200–5300 | 1.42x | 225 | 11.84x | 0 | yes |
| scene-3d | 10 | react-upstream | 4900 | 3700–5200 | 1.51x | 223 | 11.74x | 0 | yes |
| scene-3d | 10 | roact | 5100 | 4700–5750 | 1.57x | 559 | 29.42x | 0 | yes |
| scene-3d | 10 | seam | 12373 | 10900–13317 | 3.81x | 1763 | 92.79x | 0 | yes |
| scene-3d | 10 | signals | 7700 | 7100–9400 | 2.37x | 675 | 35.53x | 1 | yes |
| scene-3d | 10 | vide | 5800 | 5200–6300 | 1.78x | 211 | 11.11x | 0 | yes |
| derived-diamond | 3 | plain | 125 | 100–125 | 1.00x | 2 | 1.00x | 1 | yes |
| derived-diamond | 3 | blend | 150 | 100–175 | 1.20x | 20 | 10.00x | 1 | yes |
| derived-diamond | 3 | compose | 125 | 100–175 | 1.00x | 11 | 5.50x | 0 | yes |
| derived-diamond | 3 | fusion | 200 | 125–225 | 1.60x | 17 | 8.50x | 0 | yes |
| derived-diamond | 3 | fusion-charm | 225 | 200–300 | 1.80x | 11 | 5.50x | 0 | yes |
| derived-diamond | 3 | react | 467 | 367–533 | 3.73x | 5 | 2.50x | 1 | yes |
| derived-diamond | 3 | react-reflex | 550 | 500–650 | 4.40x | 23 | 11.50x | 6 | yes |
| derived-diamond | 3 | react-upstream | 500 | 433–533 | 4.00x | 5 | 2.50x | 2 | yes |
| derived-diamond | 3 | roact | 175 | 125–200 | 1.40x | 8 | 4.00x | 1 | yes |
| derived-diamond | 3 | seam | 250 | 200–550 | 2.00x | 20 | 10.00x | 0 | yes |
| derived-diamond | 3 | signals | 150 | 100–175 | 1.20x | 10 | 5.00x | 1 | yes |
| derived-diamond | 3 | vide | 250 | 150–275 | 2.00x | 6 | 3.00x | 0 | yes |
| derived-chain-100 | 3 | plain | 100 | 100–100 | 1.00x | 4 | 1.00x | 0 | yes |
| derived-chain-100 | 3 | blend | 475 | 375–525 | 4.75x | 329 | 82.25x | 1 | yes |
| derived-chain-100 | 3 | compose | 275 | 225–425 | 2.75x | 107 | 26.75x | 0 | yes |
| derived-chain-100 | 3 | fusion | 700 | 625–950 | 7.00x | 121 | 30.25x | 0 | yes |
| derived-chain-100 | 3 | fusion-charm | 700 | 625–825 | 7.00x | 123 | 30.75x | 1 | yes |
| derived-chain-100 | 3 | react | 800 | 734–967 | 8.00x | 114 | 28.50x | 7 | yes |
| derived-chain-100 | 3 | react-reflex | 900 | 750–950 | 9.00x | 332 | 83.00x | 11 | yes |
| derived-chain-100 | 3 | react-upstream | 867 | 667–933 | 8.67x | 106 | 26.50x | 0 | yes |
| derived-chain-100 | 3 | roact | 200 | 150–300 | 2.00x | 8 | 2.00x | 1 | yes |
| derived-chain-100 | 3 | seam | 1000 | 1000–1250 | 10.00x | 273 | 68.25x | 1 | yes |
| derived-chain-100 | 3 | signals | 350 | 275–475 | 3.50x | 171 | 42.75x | 1 | yes |
| derived-chain-100 | 3 | vide | 325 | 250–375 | 3.25x | 94 | 23.50x | 0 | yes |
| derived-fan-in-1000 | 3 | plain | 100 | 100–125 | 1.00x | 18 | 1.00x | 0 | yes |
| derived-fan-in-1000 | 3 | blend | 325 | 225–350 | 3.25x | 1506 | 83.67x | 0 | yes |
| derived-fan-in-1000 | 3 | compose | 450 | 275–450 | 4.50x | 564 | 31.33x | 3 | yes |
| derived-fan-in-1000 | 3 | fusion | 1533 | 1333–1903 | 15.33x | 890 | 49.44x | 0 | yes |
| derived-fan-in-1000 | 3 | fusion-charm | 1933 | 1767–2100 | 19.33x | 2814 | 156.33x | 1 | yes |
| derived-fan-in-1000 | 3 | react | 1800 | 1650–2100 | 18.00x | 637 | 35.39x | 34 | yes |
| derived-fan-in-1000 | 3 | react-reflex | 10102 | 6900–13200 | 101.02x | 5700 | 316.67x | 85 | yes |
| derived-fan-in-1000 | 3 | react-upstream | 1967 | 1734–2445 | 19.67x | 645 | 35.83x | 41 | yes |
| derived-fan-in-1000 | 3 | roact | 650 | 500–750 | 6.50x | 102 | 5.67x | 1 | yes |
| derived-fan-in-1000 | 3 | seam | 2650 | 2200–2850 | 26.50x | 2940 | 163.33x | 1 | yes |
| derived-fan-in-1000 | 3 | signals | 1233 | 1133–1400 | 12.33x | 1197 | 66.50x | 1 | yes |
| derived-fan-in-1000 | 3 | vide | 850 | 500–925 | 8.50x | 520 | 28.89x | 0 | yes |
| filter-as-you-type | 1 | plain | 6900 | 6600–7301 | 1.00x | 50 | 1.00x | 0 | yes |
| filter-as-you-type | 1 | blend | 17800 | 17102–18600 | 2.58x | 3017 | 60.34x | 0 | yes |
| filter-as-you-type | 1 | compose | 11000 | 10763–12551 | 1.59x | 679 | 13.58x | 11 | yes |
| filter-as-you-type | 1 | fusion (workaround) | 28500 | 24801–30200 | 4.13x | 2361 | 47.22x | 0 | yes |
| filter-as-you-type | 1 | fusion-charm (workaround) | 25700 | 23403–28300 | 3.72x | 2395 | 47.90x | 1 | yes |
| filter-as-you-type | 1 | react | 22802 | 21201–23500 | 3.30x | 3 | 0.06x | 2 | yes |
| filter-as-you-type | 1 | react-reflex | 23100 | 22400–25323 | 3.35x | 1151 | 23.02x | 0 | yes |
| filter-as-you-type | 1 | react-upstream | 23052 | 21344–25100 | 3.34x | 19 | 0.38x | 2 | yes |
| filter-as-you-type | 1 | roact | 12008 | 11701–12800 | 1.74x | 491 | 9.82x | 0 | yes |
| filter-as-you-type | 1 | seam | 25400 | 24200–26502 | 3.68x | 3837 | 76.74x | 0 | yes |
| filter-as-you-type | 1 | signals | 7800 | 7201–8400 | 1.13x | 53 | 1.06x | 0 | yes |
| filter-as-you-type | 1 | vide | 12200 | 11600–14400 | 1.77x | 968 | 19.36x | 0 | yes |
| theme-propagation | 3 | plain | 99405 | 96481–105984 | 1.00x | 49 | 1.00x | 1 | yes |
| theme-propagation | 3 | blend | 98595 | 97403–116101 | 0.99x | 2071 | 42.27x | 1 | yes |
| theme-propagation | 3 | compose | 103411 | 101909–192219 | 1.04x | 456 | 9.31x | 11 | yes |
| theme-propagation | 3 | fusion | 102634 | 99301–115218 | 1.03x | 867 | 17.69x | 0 | yes |
| theme-propagation | 3 | fusion-charm | 101800 | 100810–108701 | 1.02x | 877 | 17.90x | 0 | yes |
| theme-propagation | 3 | react | 104932 | 103702–135814 | 1.06x | 2028 | 41.39x | 0 | yes |
| theme-propagation | 3 | react-reflex | 96312 | 94735–99877 | 0.97x | 2029 | 41.41x | 0 | yes |
| theme-propagation | 3 | react-upstream | 104687 | 103391–105432 | 1.05x | 2028 | 41.39x | 8 | yes |
| theme-propagation | 3 | roact | 102200 | 101510–102725 | 1.03x | 3279 | 66.92x | 8 | yes |
| theme-propagation | 3 | seam | 97800 | 97502–102204 | 0.98x | 3469 | 70.80x | 0 | yes |
| theme-propagation | 3 | signals | 107200 | 103713–117111 | 1.08x | 904 | 18.45x | 0 | yes |
| theme-propagation | 3 | vide | 110465 | 101871–124024 | 1.11x | 605 | 12.35x | 1 | yes |
| hud-per-frame | 1 | plain | 3600 | 2900–4300 | 1.00x | 6 | 1.00x | 0 | yes |
| hud-per-frame | 1 | blend | 7800 | 7601–7900 | 2.17x | 72 | 13.00x | 0 | yes |
| hud-per-frame | 1 | compose | 5600 | 4900–5700 | 1.56x | 36 | 6.64x | 2 | yes |
| hud-per-frame | 1 | fusion | 15700 | 14000–17700 | 4.36x | 54 | 9.82x | 4 | yes |
| hud-per-frame | 1 | fusion-charm | 18700 | 16900–19400 | 5.19x | 96 | 17.45x | 1 | yes |
| hud-per-frame | 1 | react | 6500 | 6400–6700 | 1.81x | 30 | 5.36x | 0 | yes |
| hud-per-frame | 1 | react-reflex | 11100 | 9900–12000 | 3.08x | 52 | 9.55x | 0 | yes |
| hud-per-frame | 1 | react-upstream | 6800 | 5700–7100 | 1.89x | 30 | 5.45x | 0 | yes |
| hud-per-frame | 1 | roact | 6301 | 6100–7117 | 1.75x | 66 | 11.91x | 0 | yes |
| hud-per-frame | 1 | seam | 14500 | 14200–14700 | 4.03x | 166 | 30.09x | 1 | yes |
| hud-per-frame | 1 | signals | 9002 | 8200–10700 | 2.50x | 70 | 12.73x | 0 | yes |
| hud-per-frame | 1 | vide | 10100 | 9802–11694 | 2.81x | 30 | 5.36x | 0 | yes |
| teardown-under-load | 1 | plain | 38317 | 35812–39927 | 1.00x | 5 | 1.00x | 0 | yes |
| teardown-under-load | 1 | blend | 57400 | 56900–58700 | 1.50x | 16 | 3.20x | 1 | yes |
| teardown-under-load | 1 | compose | 48407 | 46700–52200 | 1.26x | 11 | 2.20x | 11 | yes |
| teardown-under-load | 1 | fusion | 68500 | 59505–72259 | 1.79x | 6 | 1.20x | 0 | yes |
| teardown-under-load | 1 | fusion-charm | 74369 | 63408–80935 | 1.94x | 1 | 0.20x | 0 | yes |
| teardown-under-load | 1 | react | 58901 | 58104–72305 | 1.54x | 1071 | 214.20x | 0 | yes |
| teardown-under-load | 1 | react-reflex | 59910 | 57717–64000 | 1.56x | 1080 | 216.00x | 0 | yes |
| teardown-under-load | 1 | react-upstream | 57592 | 56714–59293 | 1.50x | 1071 | 214.20x | 0 | yes |
| teardown-under-load | 1 | roact | 51900 | 50904–56600 | 1.35x | 72 | 14.40x | 1 | yes |
| teardown-under-load | 1 | seam | 65101 | 63500–76753 | 1.70x | 9 | 1.80x | 0 | yes |
| teardown-under-load | 1 | signals | 48703 | 46847–51810 | 1.27x | 15 | 3.00x | 1 | yes |
| teardown-under-load | 1 | vide | 48910 | 46716–50900 | 1.28x | 6 | 1.20x | 1 | yes |
| open-close-retention | 1 | plain | 66714 | 65425–68571 | 1.00x | 0 | 1.00x | 1 | yes |
| open-close-retention | 1 | blend | 122397 | 121014–124972 | 1.83x | 21 | 21.00x | 1 | yes |
| open-close-retention | 1 | compose | 89602 | 88816–96089 | 1.34x | 18 | 18.00x | 3 | yes |
| open-close-retention | 1 | fusion | 139128 | 138239–139177 | 2.09x | 6 | 6.00x | 0 | yes |
| open-close-retention | 1 | fusion-charm | 140443 | 139301–141113 | 2.11x | 8 | 8.00x | 0 | yes |
| open-close-retention | 1 | react | 120205 | 119493–124114 | 1.80x | 289 | 289.00x | 0 | yes |
| open-close-retention | 1 | react-reflex | 128701 | 126023–131905 | 1.93x | 282 | 282.00x | 0 | yes |
| open-close-retention | 1 | react-upstream | 123601 | 121539–125387 | 1.85x | 290 | 289.50x | 0 | yes |
| open-close-retention | 1 | roact | 112201 | 108702–112976 | 1.68x | 24 | 24.00x | 0 | yes |
| open-close-retention | 1 | seam | 131831 | 126702–135505 | 1.98x | 10 | 10.00x | 7 | yes |
| open-close-retention | 1 | signals | 89581 | 86186–92365 | 1.34x | 6 | 6.00x | 0 | yes |
| open-close-retention | 1 | vide | 96610 | 92273–96895 | 1.45x | 7 | 7.00x | 0 | yes |
| tree-expand-collapse | 1 | plain | 8800 | 8000–9100 | 1.00x | 51 | 1.00x | 1 | yes |
| tree-expand-collapse | 1 | blend | 21067 | 20100–22600 | 2.39x | 801 | 15.71x | 1 | yes |
| tree-expand-collapse | 1 | compose | 13404 | 12401–15277 | 1.52x | 66 | 1.29x | 7 | yes |
| tree-expand-collapse | 1 | fusion (workaround) | 23701 | 22803–27600 | 2.69x | 166 | 3.25x | 2 | yes |
| tree-expand-collapse | 1 | fusion-charm (workaround) | 23800 | 21403–25600 | 2.70x | 175 | 3.43x | 1 | yes |
| tree-expand-collapse | 1 | react | 20333 | 19400–22381 | 2.31x | 4 | 0.08x | 2 | yes |
| tree-expand-collapse | 1 | react-reflex | 19900 | 18701–24300 | 2.26x | 628 | 12.31x | 0 | yes |
| tree-expand-collapse | 1 | react-upstream | 21500 | 20400–22426 | 2.44x | 4 | 0.08x | 2 | yes |
| tree-expand-collapse | 1 | roact | 11900 | 11000–14000 | 1.35x | 33 | 0.65x | 0 | yes |
| tree-expand-collapse | 1 | seam | 26800 | 25800–29300 | 3.05x | 141 | 2.76x | 8 | yes |
| tree-expand-collapse | 1 | signals | 9100 | 8600–9707 | 1.03x | 38 | 0.75x | 0 | yes |
| tree-expand-collapse | 1 | vide | 13300 | 13113–15801 | 1.51x | 72 | 1.41x | 0 | yes |
| form-validation | 1 | plain | 8700 | 7800–9900 | 1.00x | 6 | 1.00x | 0 | yes |
| form-validation | 1 | blend | 10300 | 9400–11701 | 1.18x | 203 | 33.83x | 1 | yes |
| form-validation | 1 | compose | 10500 | 10100–11000 | 1.21x | 86 | 14.33x | 3 | yes |
| form-validation | 1 | fusion | 11900 | 11000–12600 | 1.37x | 118 | 19.67x | 0 | yes |
| form-validation | 1 | fusion-charm | 12100 | 11901–12400 | 1.39x | 156 | 26.00x | 1 | yes |
| form-validation | 1 | react | 11400 | 10800–12000 | 1.31x | 60 | 10.00x | 0 | yes |
| form-validation | 1 | react-reflex | 12200 | 11400–14000 | 1.40x | 79 | 13.17x | 1 | yes |
| form-validation | 1 | react-upstream | 11000 | 10400–12401 | 1.26x | 69 | 11.50x | 0 | yes |
| form-validation | 1 | roact | 10900 | 10000–11300 | 1.25x | 157 | 26.17x | 0 | yes |
| form-validation | 1 | seam | 13600 | 13200–13900 | 1.56x | 341 | 56.83x | 0 | yes |
| form-validation | 1 | signals | 10000 | 9600–10406 | 1.15x | 160 | 26.67x | 1 | yes |
| form-validation | 1 | vide | 12600 | 11200–14501 | 1.45x | 60 | 10.00x | 0 | yes |
| table-sort-filter | 1 | plain | 16000 | 15881–16299 | 1.00x | 89 | 1.00x | 1 | yes |
| table-sort-filter | 1 | blend | 35700 | 34402–39000 | 2.23x | 6098 | 68.52x | 0 | yes |
| table-sort-filter | 1 | compose | 24700 | 24000–27500 | 1.54x | 1349 | 15.16x | 19 | yes |
| table-sort-filter | 1 | fusion (workaround) | 54081 | 49572–59600 | 3.38x | 4464 | 50.16x | 0 | yes |
| table-sort-filter | 1 | fusion-charm (workaround) | 51401 | 48941–55305 | 3.21x | 4722 | 53.06x | 1 | yes |
| table-sort-filter | 1 | react | 77900 | 73707–84300 | 4.87x | 2993 | 33.63x | 10 | yes |
| table-sort-filter | 1 | react-reflex | 76602 | 74511–89106 | 4.79x | 2992 | 33.62x | 6 | yes |
| table-sort-filter | 1 | react-upstream | 77577 | 74733–79600 | 4.85x | 2984 | 33.53x | 2 | yes |
| table-sort-filter | 1 | roact | 27300 | 23354–32150 | 1.71x | 1011 | 11.36x | 0 | yes |
| table-sort-filter | 1 | seam | 57602 | 52700–60800 | 3.60x | 7760 | 87.19x | 0 | yes |
| table-sort-filter | 1 | signals | 18200 | 16500–20200 | 1.14x | 85 | 0.96x | 0 | yes |
| table-sort-filter | 1 | vide | 26679 | 26416–29110 | 1.67x | 1915 | 21.52x | 0 | yes |
| library-load | 1 | plain | 58 | 53–99 | 1.00x | 1 | 1.00x | 0 | yes |
| library-load | 1 | blend | 908 | 892–1230 | 15.58x | 459 | 459.00x | 456 | yes |
| library-load | 1 | compose | 826 | 743–1105 | 14.16x | 65 | 65.00x | 63 | yes |
| library-load | 1 | fusion | 16917 | 15669–18549 | 290.16x | 263 | 263.00x | 262 | yes |
| library-load | 1 | fusion-charm | 16537 | 14948–17334 | 283.66x | 310 | 310.00x | 309 | yes |
| library-load | 1 | react | 16809 | 14366–44880 | 288.32x | 1817 | 1817.00x | 1816 | yes |
| library-load | 1 | react-reflex | 33677 | 32836–66880 | 577.65x | 1975 | 1975.00x | 1971 | yes |
| library-load | 1 | react-upstream | 17098 | 16429–49782 | 293.28x | 1994 | 1994.00x | 1993 | yes |
| library-load | 1 | roact | 535 | 499–812 | 9.17x | 152 | 152.00x | 150 | yes |
| library-load | 1 | seam | 16402 | 15671–17420 | 281.33x | 242 | 242.00x | 240 | yes |
| library-load | 1 | signals | 435 | 278–455 | 7.46x | 34 | 34.00x | 33 | yes |
| library-load | 1 | vide | 488 | 440–537 | 8.37x | 147 | 147.00x | 146 | yes |
| rows-append-1000 | 1 | plain | 145060 | 141109–150207 | 1.00x | 3648 | 1.00x | 0 | yes |
| rows-append-1000 | 1 | blend | 224223 | 215701–253971 | 1.55x | 38490 | 10.55x | 1 | yes |
| rows-append-1000 | 1 | compose | 179427 | 174333–186705 | 1.24x | 10017 | 2.75x | 6 | yes |
| rows-append-1000 | 1 | fusion | 306900 | 305409–328316 | 2.12x | 20730 | 5.68x | 1 | yes |
| rows-append-1000 | 1 | fusion-charm | 325730 | 312712–339719 | 2.25x | 28578 | 7.83x | 0 | yes |
| rows-append-1000 | 1 | react | 219552 | 210821–257708 | 1.51x | 18363 | 5.03x | 0 | yes |
| rows-append-1000 | 1 | react-reflex | 232105 | 217337–237056 | 1.60x | 19956 | 5.47x | 0 | yes |
| rows-append-1000 | 1 | react-upstream | 226210 | 216886–304226 | 1.56x | 18067 | 4.95x | 0 | yes |
| rows-append-1000 | 1 | roact | 185505 | 174602–221265 | 1.28x | 26968 | 7.39x | 8383 | yes |
| rows-append-1000 | 1 | seam | 278403 | 240910–302314 | 1.92x | 46431 | 12.73x | 232 | yes |
| rows-append-1000 | 1 | signals | 169116 | 164205–179000 | 1.17x | 17489 | 4.79x | 236 | yes |
| rows-append-1000 | 1 | vide | 173523 | 163352–194606 | 1.20x | 10416 | 2.86x | 1 | yes |
| rows-clear | 1 | plain | 20417 | 19801–83604 | 1.00x | 1251 | 1.00x | 0 | yes |
| rows-clear | 1 | blend | 40720 | 39355–42800 | 1.99x | 4049 | 3.24x | 0 | yes |
| rows-clear | 1 | compose | 29711 | 28300–30119 | 1.46x | 1825 | 1.46x | 13 | yes |
| rows-clear | 1 | fusion | 56900 | 54808–57906 | 2.79x | 3433 | 2.74x | 1 | yes |
| rows-clear | 1 | fusion-charm | 55716 | 54787–56459 | 2.73x | 7321 | 5.85x | 0 | yes |
| rows-clear | 1 | react | 28601 | 27089–29904 | 1.40x | 4480 | 3.58x | 0 | yes |
| rows-clear | 1 | react-reflex | 31003 | 29148–34794 | 1.52x | 6634 | 5.30x | 64 | yes |
| rows-clear | 1 | react-upstream | 27802 | 27300–31402 | 1.36x | 4464 | 3.57x | 0 | yes |
| rows-clear | 1 | roact | 28800 | 28309–29800 | 1.41x | 4205 | 3.36x | 0 | yes |
| rows-clear | 1 | seam | 54774 | 48500–55304 | 2.68x | 9107 | 7.28x | 1 | yes |
| rows-clear | 1 | signals | 25665 | 24774–26900 | 1.26x | 4386 | 3.51x | 0 | yes |
| rows-clear | 1 | vide | 24201 | 23900–25001 | 1.19x | 1613 | 1.29x | 1 | yes |
| rows-create-1000 | 1 | plain | 138000 | 136527–139504 | 1.00x | 1837 | 1.00x | 0 | yes |
| rows-create-1000 | 1 | blend | 209408 | 186707–226919 | 1.52x | 19456 | 10.59x | 0 | yes |
| rows-create-1000 | 1 | compose | 162503 | 158931–167399 | 1.18x | 5073 | 2.76x | 0 | yes |
| rows-create-1000 | 1 | fusion | 219841 | 206392–244111 | 1.59x | 10619 | 5.78x | 1 | yes |
| rows-create-1000 | 1 | fusion-charm | 216226 | 212789–229852 | 1.57x | 14525 | 7.91x | 1 | yes |
| rows-create-1000 | 1 | react | 198726 | 194308–202205 | 1.44x | 8638 | 4.70x | 0 | yes |
| rows-create-1000 | 1 | react-reflex | 206602 | 199843–334869 | 1.50x | 9572 | 5.21x | 72 | yes |
| rows-create-1000 | 1 | react-upstream | 197701 | 193257–221269 | 1.43x | 8623 | 4.69x | 0 | yes |
| rows-create-1000 | 1 | roact | 178690 | 163572–186002 | 1.29x | 13595 | 7.40x | 4197 | yes |
| rows-create-1000 | 1 | seam | 220507 | 208002–228922 | 1.60x | 23537 | 12.81x | 0 | yes |
| rows-create-1000 | 1 | signals | 149505 | 147706–161300 | 1.08x | 9058 | 4.93x | 1 | yes |
| rows-create-1000 | 1 | vide | 165900 | 161703–192201 | 1.20x | 4948 | 2.69x | 0 | yes |
| rows-create-10000 | 1 | plain | 1685301 | 1676907–1745366 | 1.00x | 17002 | 1.00x | 0 | yes |
| rows-create-10000 | 1 | blend | 2522934 | 2272392–2923249 | 1.50x | 189302 | 11.13x | 0 | yes |
| rows-create-10000 | 1 | compose | 2113650 | 2101086–2131646 | 1.25x | 50576 | 2.97x | 9 | yes |
| rows-create-10000 | 1 | fusion | 5885296 | 5565805–6057783 | 3.49x | 105262 | 6.19x | 104 | yes |
| rows-create-10000 | 1 | fusion-charm | 6023995 | 5824499–6048037 | 3.57x | 146272 | 8.60x | 1730 | yes |
| rows-create-10000 | 1 | react | 4726796 | 4609061–4833225 | 2.80x | 85086 | 5.00x | 829 | yes |
| rows-create-10000 | 1 | react-reflex | 4651015 | 4640536–4906879 | 2.76x | 93252 | 5.48x | 940 | yes |
| rows-create-10000 | 1 | react-upstream | 4537604 | 4527993–4787342 | 2.69x | 85746 | 5.04x | 632 | yes |
| rows-create-10000 | 1 | roact | 2101536 | 2092256–2118456 | 1.25x | 132850 | 7.81x | 40235 | yes |
| rows-create-10000 | 1 | seam | 2787262 | 2671166–2835111 | 1.65x | 236978 | 13.94x | 20 | yes |
| rows-create-10000 | 1 | signals | 1944819 | 1769265–2208428 | 1.15x | 89486 | 5.26x | 4 | yes |
| rows-create-10000 | 1 | vide | 1941340 | 1897149–2139118 | 1.15x | 48519 | 2.85x | 0 | yes |
| rows-remove-one | 1 | plain | 400 | 300–500 | 1.00x | 1420 | 1.00x | 8 | yes |
| rows-remove-one | 1 | blend | 1500 | 1400–1700 | 3.75x | 18349 | 12.92x | 8 | yes |
| rows-remove-one | 1 | compose | 1100 | 900–1400 | 2.75x | 4451 | 3.13x | 13 | yes |
| rows-remove-one | 1 | fusion (workaround) | 34202 | 33905–35017 | 85.50x | 10993 | 7.74x | 1 | yes |
| rows-remove-one | 1 | fusion-charm (workaround) | 33300 | 32601–33351 | 83.25x | 14946 | 10.53x | 2 | yes |
| rows-remove-one | 1 | react | 14032 | 12100–18000 | 35.08x | 13168 | 9.27x | 0 | yes |
| rows-remove-one | 1 | react-reflex | 16376 | 15800–20800 | 40.94x | 14110 | 9.94x | 64 | yes |
| rows-remove-one | 1 | react-upstream | 14300 | 13300–16303 | 35.75x | 13160 | 9.27x | 0 | yes |
| rows-remove-one | 1 | roact | 7400 | 7000–8200 | 18.50x | 13784 | 9.71x | 4170 | yes |
| rows-remove-one | 1 | seam | 9100 | 8700–9400 | 22.75x | 23105 | 16.27x | 1 | yes |
| rows-remove-one | 1 | signals | 1700 | 1600–2200 | 4.25x | 8621 | 6.07x | 0 | yes |
| rows-remove-one | 1 | vide | 1400 | 1200–1600 | 3.50x | 4562 | 3.21x | 9 | yes |
| rows-swap | 1 | plain | 100 | 100–100 | 1.00x | 1853 | 1.00x | 0 | yes |
| rows-swap | 1 | blend | 800 | 700–808 | 8.00x | 18786 | 10.14x | 0 | yes |
| rows-swap | 1 | compose | 300 | 300–600 | 3.00x | 4885 | 2.64x | 12 | yes |
| rows-swap | 1 | fusion | 32500 | 32204–33402 | 325.00x | 9984 | 5.39x | 1 | yes |
| rows-swap | 1 | fusion-charm | 31166 | 30780–32107 | 311.66x | 14226 | 7.68x | 0 | yes |
| rows-swap | 1 | react | 23002 | 22301–23125 | 230.02x | 9854 | 5.32x | 0 | yes |
| rows-swap | 1 | react-reflex | 27300 | 25900–31462 | 273.00x | 10834 | 5.85x | 64 | yes |
| rows-swap | 1 | react-upstream | 23100 | 22027–23640 | 231.00x | 9885 | 5.33x | 0 | yes |
| rows-swap | 1 | roact | 2000 | 2000–2300 | 20.00x | 13916 | 7.51x | 4221 | yes |
| rows-swap | 1 | seam | 7900 | 6900–8800 | 79.00x | 23551 | 12.71x | 0 | yes |
| rows-swap | 1 | signals | 800 | 700–800 | 8.00x | 9082 | 4.90x | 9 | yes |
| rows-swap | 1 | vide | 100 | 100–200 | 1.00x | 4972 | 2.68x | 0 | yes |
| rows-update-every-10th | 1 | plain | 3800 | 3508–5700 | 1.00x | 1397 | 1.00x | 1 | yes |
| rows-update-every-10th | 1 | blend | 3800 | 3600–3900 | 1.00x | 18779 | 13.44x | 0 | yes |
| rows-update-every-10th | 1 | compose | 3800 | 3700–4001 | 1.00x | 4509 | 3.23x | 16 | yes |
| rows-update-every-10th | 1 | fusion | 4100 | 4000–4900 | 1.08x | 9991 | 7.15x | 0 | yes |
| rows-update-every-10th | 1 | fusion-charm | 4300 | 4100–4400 | 1.13x | 13896 | 9.95x | 0 | yes |
| rows-update-every-10th | 1 | react | 3900 | 3800–4338 | 1.03x | 8615 | 6.17x | 0 | yes |
| rows-update-every-10th | 1 | react-reflex | 5711 | 5400–6800 | 1.50x | 9547 | 6.83x | 71 | yes |
| rows-update-every-10th | 1 | react-upstream | 4005 | 3900–4500 | 1.05x | 8288 | 5.93x | 72 | yes |
| rows-update-every-10th | 1 | roact | 4000 | 3800–4000 | 1.05x | 13405 | 9.60x | 0 | yes |
| rows-update-every-10th | 1 | seam | 8500 | 8200–8900 | 2.24x | 23576 | 16.88x | 0 | yes |
| rows-update-every-10th | 1 | signals | 4000 | 3800–5900 | 1.05x | 8802 | 6.30x | 1 | yes |
| rows-update-every-10th | 1 | vide | 4000 | 3600–5003 | 1.05x | 4668 | 3.34x | 8 | yes |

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
| blend | 30 | 2.21x | 17.88x | 2.21x | 17.74x |
| compose | 30 | 1.71x | 5.72x | 1.67x | 5.69x |
| fusion | 30 | 5.08x | 10.32x | 4.97x | 10.22x |
| fusion-charm | 30 | 4.75x | 11.42x | 4.64x | 11.34x |
| react | 29 | 3.89x | 8.01x | 3.89x | 8.01x |
| react-reflex | 29 | 4.27x | 14.87x | 4.27x | 14.87x |
| react-upstream | 29 | 3.95x | 8.46x | 3.95x | 8.46x |
| roact | 29 | 2.23x | 8.01x | 2.23x | 8.01x |
| seam | 30 | 4.01x | 18.79x | 4.00x | 18.38x |
| signals | 29 | 1.69x | 4.86x | 1.69x | 4.86x |
| vide | 30 | 1.91x | 4.65x | 1.87x | 4.64x |
