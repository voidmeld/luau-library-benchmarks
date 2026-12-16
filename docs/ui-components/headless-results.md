# UI components comparison

Harness revision: `d00361a8aae115a30bf1a0564df3115752ed4d40`. Facet: `11faa4374b0e17e6c103801538f1781cae0168d3`.

Measured on 2026-12-16 (UTC) on `ubuntu-latest` in [Library comparison run 49695485715](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/49695485715).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1603.824 | 1525.192–1680.024 | 1.00x | 363.000 | 1.00x | 131.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 11477.991 | 10896.276–12080.593 | 7.16x | 2058.000 | 5.67x | 214.000 | 1575 | 516 |
| hud-60-frames | 60 | plain | 1218.951 | 1150.155–1266.813 | 1.00x | 351.000 | 1.00x | 121.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2124.578 | 2070.777–2179.361 | 1.74x | 2057.000 | 5.86x | 201.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 23334.486 | 22882.615–27251.152 | 1.00x | 2017.000 | 1.00x | 206.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 51343.759 | 48516.379–60880.939 | 2.20x | 4465.000 | 2.21x | 296.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 348.157 | 323.367–382.790 | 1.00x | 11439.000 | 1.00x | 135.000 | 0 | 0 |
| inventory-500 | 40 | facet | 884.742 | 846.506–912.645 | 2.54x | 24893.000 | 2.18x | 266.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2525.056 | 2446.913–2563.435 | 1.00x | 2398.000 | 1.00x | 151.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 6576.225 | 6558.785–6959.282 | 2.60x | 5900.000 | 2.46x | 218.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3269.942 | 3161.147–3427.443 | 1.00x | 574.000 | 1.00x | 76.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 6327.964 | 6246.845–6462.455 | 1.94x | 2940.000 | 5.12x | 233.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 13415.135 | 13159.222–13862.607 | 1.00x | 1176.000 | 1.00x | 127.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 36576.163 | 36351.464–37061.489 | 2.73x | 3710.000 | 3.15x | 122.000 | 2250 | 250 |
| card-collection-60 | 1 | plain | 24645.443 | 24035.786–24912.858 | 1.00x | 4430.000 | 1.00x | 109.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 71751.180 | 70393.944–73747.674 | 2.91x | 9220.000 | 2.08x | 165.000 | 4209 | 1082 |
| mixed-scroll-300 | 50 | plain | 277.698 | 265.386–315.452 | 1.00x | 6627.000 | 1.00x | 125.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 352.867 | 330.800–371.094 | 1.27x | 14551.000 | 2.20x | 254.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1110.598 | 1088.863–1161.638 | 1.00x | 1795.000 | 1.00x | 184.000 | 74 | 4 |
| settings-17-values | 17 | facet | 2359.718 | 2286.895–2413.047 | 2.12x | 3591.000 | 2.00x | 303.000 | 29 | 0 |
| text-input-200 | 200 | plain | 921.198 | 910.177–936.225 | 1.00x | 316.000 | 1.00x | 92.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1474.071 | 1449.162–1514.470 | 1.60x | 2003.000 | 6.34x | 186.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 504.059 | 486.733–547.210 | 1.00x | 734.000 | 1.00x | 88.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 511.426 | 479.556–526.701 | 1.01x | 2781.000 | 3.79x | 180.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2205.415 | 2101.918–2302.041 | 1.00x | 676.000 | 1.00x | 169.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 8946.037 | 8821.890–9024.318 | 4.06x | 2481.000 | 3.67x | 372.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 2576.411 | 2451.754–2639.241 | 1.00x | 411.000 | 1.00x | 132.000 | 211 | 52 |
| toast-stream-4 | 8 | facet | 6476.296 | 6395.052–7654.697 | 2.51x | 2000.000 | 4.87x | 239.000 | 269 | 59 |
| tabs-5-5-switches | 5 | plain | 638.348 | 606.104–654.717 | 1.00x | 553.000 | 1.00x | 156.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 2210.291 | 2155.431–3063.021 | 3.46x | 2889.000 | 5.22x | 307.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 21698.444 | 21389.181–22426.511 | 1.00x | 1937.000 | 1.00x | 178.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 42751.525 | 41860.846–43391.652 | 1.97x | 3171.000 | 1.64x | 371.000 | 1770 | 295 |
| navigation-5-6-cycles | 60 | plain | 17837.875 | 17262.697–18652.684 | 1.00x | 458.000 | 1.00x | 182.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 36366.778 | 35470.167–36959.177 | 2.04x | 2260.000 | 4.93x | 292.000 | 2184 | 360 |
| leaderboard-100 | 6 | plain | 3520.689 | 3285.707–3565.758 | 1.00x | 8310.000 | 1.00x | 129.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 8556.878 | 8215.340–9143.781 | 2.43x | 19624.000 | 2.36x | 295.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 50.427 | 46.384–76.256 | 1.00x | 2288.000 | 1.00x | 103.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 443.455 | 398.952–457.151 | 8.79x | 6398.000 | 2.80x | 212.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 402716.669 | 397860.640–417685.917 | 1.00x | 5901.000 | 1.00x | 111.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 826353.301 | 814986.159–833798.445 | 2.05x | 8789.000 | 1.49x | 736.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2464.941 | 2389.769–2496.396 | 1.00x | 681.000 | 1.00x | 212.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 11677.581 | 11365.759–12934.489 | 4.74x | 2685.000 | 3.94x | 306.000 | 533 | 48 |
| input-type-switch-20 | 20 | plain | 9703.812 | 9485.541–10386.157 | 1.00x | 1056.000 | 1.00x | 140.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 14726.705 | 14560.556–15028.361 | 1.52x | 3237.000 | 3.07x | 203.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 6085.559 | 5958.185–6824.740 | 1.00x | 1098.000 | 1.00x | 136.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 7968.473 | 7789.268–8074.363 | 1.31x | 3086.000 | 2.81x | 157.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 64.693 | 59.230–81.609 | 1.00x | 585.000 | 1.00x | 107.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 1782.597 | 1764.909–1812.416 | 27.55x | 2628.000 | 4.49x | 170.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 305.283 | 269.545–328.329 | 1.00x | 426.000 | 1.00x | 131.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 619.750 | 578.326–645.029 | 2.03x | 2268.000 | 5.32x | 274.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 304.784 | 289.738–325.942 | 1.00x | 316.000 | 1.00x | 82.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1356.993 | 1311.088–1419.378 | 4.45x | 2083.000 | 6.59x | 229.000 | 60 | 0 |
| gamepad-grid-6x6 | 35 | plain | 51745.023 | 50957.291–52606.735 | 1.00x | 4253.000 | 1.00x | 3190.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 71540.468 | 70672.616–72200.416 | 1.38x | 12463.000 | 2.93x | 4417.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3043.792 | 3009.930–3527.125 | 1.00x | 4683.000 | 1.00x | 149.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 21594.043 | 21209.966–21818.289 | 7.09x | 9596.000 | 2.05x | 228.000 | 1023 | 138 |
| modal-on-modal | 12 | plain | 10340.302 | 10079.538–10541.368 | 1.00x | 426.000 | 1.00x | 230.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 32479.255 | 31849.257–33542.324 | 3.14x | 2966.000 | 6.96x | 241.000 | 784 | 137 |
| button-native-scale-50 | 6 | plain | 427.838 | 409.444–483.494 | 1.00x | 1529.000 | 1.00x | 128.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 445.390 | 421.786–484.553 | 1.04x | 4061.000 | 2.66x | 169.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.66x | 3.36x |

## Workloads

- `main-menu-cold`: Install the theme StyleSheet and mount a surface with a title, six actions and a footer; runtime and control-factory setup is excluded.
- `hud-60-frames`: Update health fill, ammo, currency and timer once per simulated frame.
- `world-markers-50`: Update the labels of 50 native BillboardGui markers in the player's GUI, adorned to anchored Parts in the Workspace.
- `inventory-500`: Select among 500 retained slots 40 times; each slot has an activation target and selected state.
- `shop-filter-200`: Edit a native TextBox with ten queries, including empty and no match; retain the 200 catalog rows and set their visibility.
- `virtual-scroll-2000`: Scroll a fixed 40-pixel row window down in 796-pixel steps; the plain lane keeps a small reusable row pool.
- `chat-append-250`: Append 250 keyed messages; remove the oldest when the log exceeds 100 rows.
- `card-collection-60`: Mount 60 cards with the same artwork, item title and price caption; theme setup is excluded.
- `mixed-scroll-300`: Scroll 300 retained mixed rows: 100 text rows, 100 action buttons and 100 text cards.
- `settings-17-values`: Change ten toggles, four sliders and three segmented pickers; native value readouts show the result. Toggles and picker segments change through their Activated input, sliders through the model in headless worlds and a track drag in Studio. While a slider holds native selection, its arrow, shoulder and cancel InputContexts follow its value; the picker selection fill slides with the theme control spring.
- `text-input-200`: Type 200 characters through a native TextBox; validation rejects punctuation and accepts letters. While the field edits, an InputContext holds the arrow keys and Escape or ButtonB cancels to the text at focus; the 100th character is followed by a cancel and the next by a new focus.
- `button-feedback-50`: Visit 15 of 50 buttons through Hover, Press and Idle, one frame each. Facet uses its theme state rules; plain uses its own Hover and Press StyleRules with the same colours and timings. Checkpoints compare the styled paint during the release transition and after it settles; the Studio driver uses real mouse input.
- `stepper-segments-100`: Change a bounded quantity and a segmented choice 100 times, then render one frame. Every tenth change goes through the Increase button and a segment's Activated input, the rest through the application model. The stepper has 44-pixel Decrease and Increase icon buttons that repeat while held and disable at the limits; the picker selection fill slides with the theme control spring.
- `toast-stream-4`: Show 4 one-shot result toasts with a shared expiry parameter (four seconds headless, 0.05 seconds Studio). Both lanes stack toasts at the top of the overlay, show at most three and queue up to eight, slide each in with the theme present easing while fading it linearly, and fade only under reduced motion.
- `tabs-5-5-switches`: Select a peer tab and activate it, 5 times among five tabs, keeping each visited page and its content. Both lanes centre a scrolling 44-pixel tab bar, paint the current tab and its 2-pixel underline, keep each page a selection group with a per-tab focus bookmark, and enable L1 and R1 while focus is in the bar.
- `radial-8-cycles`: Open a four-command donut radial menu from its launcher, activate Wave and let it close, 8 times, with a checkpoint in the middle of each enter and exit. Both lanes size the inner radius from the launcher with a 96-pixel ring, fit each label box to its sector, catch outside input on a transparent scrim, draw four Path2D sectors and a centre close button, spread the ring out from 0.2 scale with the theme radial timings, highlight the candidate or focused sector, hide the launcher until the exit ends, and add the modal back and radial input contexts.
- `navigation-5-6-cycles`: Push five child pages, then select and activate each page's Back button to pop it, 6 times. Both lanes keep covered pages, show a 44-pixel bar with the destination title (left on the root, centred on child pages) and a Back button with a chevron and label, bind Escape and ButtonB to back, and move focus into the page that becomes top; the root has no Back action.
- `leaderboard-100`: Sort 100 retained player rows by name, replace every score and scroll down, press the Score header twice for ascending and descending order, then replace every score again and let moved rows finish their glide. Checkpoints report rows in motion without their geometry.
- `theme-swap-200`: Swap the content colour on 200 themed buttons and back. Each swap is checked mid-transition and after the theme paint transition settles. Facet updates its theme source; plain sets one colour attribute on its theme StyleSheet.
- `heavy-screen-20-cycles`: Close a scrolling screen of 200 actions and 200 text rows and open a fresh one, 20 times, inside one themed ScreenGui. Each lifetime is laid out for one frame. The theme StyleSheet stays mounted.
- `tile-transfer-10`: Pick up 10 tiles with keyboard activation and drop each into the second grid. Before each pickup the player waits for the previous drop preview to shrink away. Checkpoints alternate between the held state and the moment after the drop; the last one waits for the final preview.
- `input-type-switch-20`: Switch the authored preferred-input fact between keyboard and gamepad on 20 action controls and prompts. This measures adaptation after input detection.
- `localized-text-swap-50`: Swap translated strings on 50 retained labels between English and German. Both lanes use the same LocalizationTable translators and disable automatic localization of translated text.
- `text-size-preference-50`: Change an authored text-size preference across four ranks on a 50-label screen. Facet updates its theme text-size tokens; plain updates one native StyleSheet text-size token that its body rule reads.
- `phone-rotation-hub`: Rotate a retained hub between 390 by 844 and 844 by 390 layout units. Turn its subject, task list and action column without remounting the controls.
- `hud-composition-step-down`: Resize a HUD from 800 to 400 layout units. Keep rich and compact status forms mounted, choose the richest form that fits, pop the new form in and restore the rich form on expansion.
- `gamepad-grid-6x6`: Walk all 36 retained cells of a six by six grid in a snake path. Both hosts send D-pad keys through their input host and check native selection. Facet uses VirtualGrid with its focus scope; plain uses transparent selectable hit buttons over text cells. Both hold Home, End, page and direction keys in priority 200 InputContexts while the grid holds selection.
- `drag-reorder-100`: Drag the first of 100 retained rows after the fifth row, 10 times: odd steps press and move past the 6-pixel threshold, even steps drop. Facet uses VirtualList reorderable and onReorder; plain uses a UIDragDetector per row, a divider drop line, a drag ghost, a priority 400 cancel InputContext and the theme snappy spring for row travel, plus keyboard pick-up, move, drop and cancel. Headless worlds fire the row detector after checking that it is enabled; Studio drags with the real mouse.
- `modal-on-modal`: Open a confirmation over a retained dialog, close the upper dialog, then close the lower dialog. Both lanes trap selection, suspend lower input and restore focus in stack order.
- `button-native-scale-50`: Toggle a geometry state tag on 50 button faces. Both lanes use the same native StyleRule Scale transitions on an inner UIScale, with a stable hit target.
