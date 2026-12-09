# UI components comparison

Harness revision: `cf522d630c049d9ee94c83eb08fd6a75a1b6baeb`. Facet: `6f290ed821eab20d968ad9db46b5490267efe298`.

Measured on 2026-12-09 (UTC) on `ubuntu-latest` (AMD EPYC 9V74 80-Core Processor) in [Library comparison run 48212532544](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/48212532544). [Run 48212543126](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/48212543126) also ran the same UI comparison.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1615.824 | 1591.158–1684.536 | 1.00x | 332.000 | 1.00x | 99.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 11431.447 | 11314.273–11586.889 | 7.07x | 1978.000 | 5.96x | 162.000 | 1543 | 505 |
| hud-60-frames | 60 | plain | 1215.278 | 1189.520–1233.275 | 1.00x | 343.000 | 1.00x | 107.000 | 252 | 0 |
| hud-60-frames | 60 | facet | 2014.597 | 1994.608–2432.879 | 1.66x | 2023.000 | 5.90x | 101.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 28064.580 | 26988.980–32359.119 | 1.00x | 1982.000 | 1.00x | 123.000 | 6253 | 0 |
| world-markers-50 | 100 | facet | 62411.978 | 57805.986–65125.585 | 2.22x | 4878.000 | 2.46x | 130.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 382.899 | 377.341–400.336 | 1.00x | 11431.000 | 1.00x | 103.000 | 0 | 0 |
| inventory-500 | 40 | facet | 925.386 | 907.220–952.487 | 2.42x | 24972.000 | 2.18x | 244.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3123.076 | 3087.874–3191.768 | 1.00x | 2397.000 | 1.00x | 151.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 7528.871 | 7470.173–7733.155 | 2.41x | 5890.000 | 2.46x | 172.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3393.389 | 3301.983–3525.545 | 1.00x | 581.000 | 1.00x | 77.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 6504.517 | 6444.307–7262.895 | 1.92x | 2997.000 | 5.16x | 155.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 12652.634 | 12374.830–12920.492 | 1.00x | 1128.000 | 1.00x | 118.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 41046.325 | 40550.127–41620.179 | 3.24x | 3859.000 | 3.42x | 104.000 | 2250 | 250 |
| card-collection-60 | 1 | plain | 23577.144 | 23402.344–25456.090 | 1.00x | 4454.000 | 1.00x | 149.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 69498.560 | 67913.828–73014.121 | 2.95x | 9774.000 | 2.19x | 142.000 | 4269 | 1082 |
| mixed-scroll-300 | 50 | plain | 275.890 | 269.030–385.824 | 1.00x | 6665.000 | 1.00x | 108.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 349.991 | 343.301–361.718 | 1.27x | 15237.000 | 2.29x | 228.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1125.434 | 1095.891–1170.421 | 1.00x | 1795.000 | 1.00x | 176.000 | 57 | 4 |
| settings-17-values | 17 | facet | 2655.921 | 2524.385–2718.414 | 2.36x | 3688.000 | 2.05x | 248.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1073.777 | 1065.154–1086.556 | 1.00x | 300.000 | 1.00x | 83.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1676.984 | 1652.949–1691.406 | 1.56x | 1990.000 | 6.63x | 116.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 577.138 | 567.094–586.322 | 1.00x | 750.000 | 1.00x | 112.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 564.620 | 557.129–578.321 | 0.98x | 2798.000 | 3.73x | 84.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2429.895 | 2366.580–2507.290 | 1.00x | 684.000 | 1.00x | 188.000 | 312 | 1 |
| stepper-segments-100 | 100 | facet | 8456.129 | 8316.461–8559.053 | 3.48x | 2495.000 | 3.65x | 290.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 2580.739 | 2454.692–2625.185 | 1.00x | 359.000 | 1.00x | 124.000 | 205 | 52 |
| toast-stream-4 | 8 | facet | 6716.643 | 6535.583–7874.054 | 2.60x | 2019.000 | 5.62x | 171.000 | 269 | 59 |
| tabs-5-5-switches | 5 | plain | 731.968 | 709.846–772.839 | 1.00x | 560.000 | 1.00x | 138.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 2752.846 | 2691.554–2850.892 | 3.76x | 2936.000 | 5.24x | 197.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 22842.933 | 22364.992–23547.672 | 1.00x | 1905.000 | 1.00x | 146.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 39156.973 | 38751.280–40676.044 | 1.71x | 3222.000 | 1.69x | 339.000 | 1770 | 295 |
| navigation-5-6-cycles | 60 | plain | 17343.092 | 17302.852–18223.091 | 1.00x | 401.000 | 1.00x | 180.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 34893.813 | 34487.279–47992.110 | 2.01x | 2293.000 | 5.72x | 250.000 | 2184 | 360 |
| leaderboard-100 | 6 | plain | 3678.864 | 3639.054–3718.052 | 1.00x | 8327.000 | 1.00x | 104.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 8843.458 | 8403.874–10547.003 | 2.40x | 20126.000 | 2.42x | 280.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 52.668 | 48.442–62.273 | 1.00x | 2297.000 | 1.00x | 87.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 683.807 | 673.803–799.129 | 12.98x | 6421.000 | 2.80x | 220.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 386457.076 | 354509.923–417961.381 | 1.00x | 5932.000 | 1.00x | 127.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 876378.032 | 852971.285–923092.954 | 2.27x | 8915.000 | 1.50x | 692.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2502.484 | 2448.373–2602.372 | 1.00x | 689.000 | 1.00x | 220.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 12020.505 | 11653.900–13052.230 | 4.80x | 2700.000 | 3.92x | 220.000 | 533 | 48 |
| input-type-switch-20 | 20 | plain | 10012.808 | 9870.186–11209.048 | 1.00x | 1047.000 | 1.00x | 140.000 | 1600 | 200 |
| input-type-switch-20 | 20 | facet | 15303.791 | 14989.213–15842.272 | 1.53x | 3448.000 | 3.29x | 92.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 6941.978 | 6757.974–7377.886 | 1.00x | 1114.000 | 1.00x | 65.000 | 1500 | 0 |
| localized-text-swap-50 | 10 | facet | 9394.236 | 9301.698–9854.109 | 1.35x | 3563.000 | 3.20x | 103.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 70.815 | 64.896–80.470 | 1.00x | 569.000 | 1.00x | 84.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 1975.580 | 1931.143–1999.464 | 27.90x | 2804.000 | 4.93x | 123.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 252.215 | 242.261–272.325 | 1.00x | 434.000 | 1.00x | 140.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 451.202 | 435.518–476.539 | 1.79x | 2287.000 | 5.27x | 207.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 342.289 | 337.883–358.484 | 1.00x | 308.000 | 1.00x | 90.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1127.097 | 1111.954–1146.265 | 3.29x | 2166.000 | 7.03x | 158.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 53137.521 | 52513.643–54423.985 | 1.00x | 4396.000 | 1.00x | 3302.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 72480.687 | 71943.357–73580.873 | 1.36x | 12410.000 | 2.82x | 4467.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2956.909 | 2885.493–3029.477 | 1.00x | 4636.000 | 1.00x | 103.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 21149.895 | 20819.052–22669.034 | 7.15x | 9835.000 | 2.12x | 265.000 | 1023 | 138 |
| modal-on-modal | 12 | plain | 10638.997 | 10449.706–11043.779 | 1.00x | 419.000 | 1.00x | 230.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 30504.741 | 30179.918–30752.320 | 2.87x | 2772.000 | 6.62x | 194.000 | 784 | 137 |
| button-native-scale-50 | 6 | plain | 570.810 | 555.226–623.427 | 1.00x | 1633.000 | 1.00x | 88.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 532.452 | 505.442–580.053 | 0.93x | 3889.000 | 2.38x | 167.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.64x | 3.47x |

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
