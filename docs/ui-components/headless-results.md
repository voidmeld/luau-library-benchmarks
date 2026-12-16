# UI components comparison

Harness revision: `66bcdd51d7822e48baa8b349e18c9edf26d4b61b`. Facet: `5a7a5469e32259459829a41aadd509d1c46e2069`.

Measured on 2026-12-16 (UTC) on `ubuntu-latest` in [Library comparison run 49869179500](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/49869179500).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1584.584 | 1500.357–3699.505 | 1.00x | 363.000 | 1.00x | 139.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2342.135 | 2189.996–2679.812 | 1.48x | 419.000 | 1.15x | 166.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1100.225 | 1069.580–3366.966 | 1.00x | 303.000 | 1.00x | 82.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 1823.914 | 1765.887–1964.346 | 1.66x | 404.000 | 1.33x | 162.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 22216.602 | 20795.875–25798.701 | 1.00x | 1945.000 | 1.00x | 142.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 48195.885 | 43157.665–53482.037 | 2.17x | 2885.000 | 1.48x | 225.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 347.082 | 320.192–365.750 | 1.00x | 11471.000 | 1.00x | 153.000 | 0 | 0 |
| inventory-500 | 40 | facet | 911.691 | 898.622–997.520 | 2.63x | 23807.000 | 2.08x | 237.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2307.201 | 2247.872–2341.703 | 1.00x | 2356.000 | 1.00x | 105.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 4252.688 | 4185.877–4396.284 | 1.84x | 4430.000 | 1.88x | 228.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 2686.231 | 2519.621–2979.703 | 1.00x | 574.000 | 1.00x | 92.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 5968.459 | 5884.552–6166.767 | 2.22x | 1319.000 | 2.30x | 162.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 11924.827 | 11305.177–12699.946 | 1.00x | 1152.000 | 1.00x | 87.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 34456.586 | 34090.025–36212.197 | 2.89x | 2009.000 | 1.74x | 243.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 21552.283 | 21170.549–22201.750 | 1.00x | 4462.000 | 1.00x | 150.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 65738.817 | 63720.080–68574.543 | 3.05x | 7911.000 | 1.77x | 160.000 | 4242 | 1093 |
| mixed-scroll-300 | 50 | plain | 212.780 | 204.647–415.966 | 1.00x | 6664.000 | 1.00x | 165.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 295.995 | 282.816–314.123 | 1.39x | 13162.000 | 1.98x | 263.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1089.740 | 1071.732–1200.406 | 1.00x | 1786.000 | 1.00x | 136.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1098.903 | 994.857–2593.301 | 1.01x | 2176.000 | 1.22x | 321.000 | 29 | 0 |
| text-input-200 | 200 | plain | 805.812 | 778.452–838.892 | 1.00x | 324.000 | 1.00x | 100.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1354.077 | 1342.670–1384.342 | 1.68x | 328.000 | 1.01x | 115.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 472.221 | 454.564–484.109 | 1.00x | 727.000 | 1.00x | 96.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 461.795 | 447.233–486.071 | 0.98x | 1254.000 | 1.72x | 228.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2073.809 | 2045.566–2118.656 | 1.00x | 668.000 | 1.00x | 180.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 6358.392 | 6260.304–6638.013 | 3.07x | 974.000 | 1.46x | 320.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 2621.434 | 2476.746–2771.819 | 1.00x | 354.000 | 1.00x | 115.000 | 205 | 52 |
| toast-stream-4 | 8 | facet | 7506.793 | 7029.815–8340.407 | 2.86x | 355.000 | 1.00x | 194.000 | 295 | 68 |
| tabs-5-5-switches | 5 | plain | 692.512 | 649.497–784.750 | 1.00x | 563.000 | 1.00x | 98.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1504.083 | 1415.860–1669.943 | 2.17x | 1383.000 | 2.46x | 316.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 20174.628 | 19359.923–20925.768 | 1.00x | 1945.000 | 1.00x | 178.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 39701.372 | 37614.092–41185.986 | 1.97x | 1605.000 | 0.83x | 325.000 | 1824 | 313 |
| navigation-5-6-cycles | 60 | plain | 16274.322 | 16133.169–17029.869 | 1.00x | 417.000 | 1.00x | 148.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 35450.009 | 34786.922–36503.394 | 2.18x | 603.000 | 1.45x | 325.000 | 2229 | 375 |
| leaderboard-100 | 6 | plain | 3338.883 | 3136.959–3512.994 | 1.00x | 8335.000 | 1.00x | 160.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 7673.433 | 7404.769–8921.081 | 2.30x | 18544.000 | 2.22x | 271.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 49.324 | 46.991–61.723 | 1.00x | 2217.000 | 1.00x | 63.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 223.336 | 216.486–240.562 | 4.53x | 4910.000 | 2.21x | 235.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 400959.389 | 349526.905–438282.369 | 1.00x | 5980.000 | 1.00x | 142.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 813102.009 | 802560.772–1002367.893 | 2.03x | 7277.000 | 1.22x | 715.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2357.337 | 2315.554–2398.448 | 1.00x | 690.000 | 1.00x | 219.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 9402.626 | 8870.686–10004.753 | 3.99x | 1124.000 | 1.63x | 251.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 9184.886 | 8602.942–13446.007 | 1.00x | 1008.000 | 1.00x | 92.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 15581.440 | 15076.420–21139.221 | 1.70x | 1579.000 | 1.57x | 155.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 5736.860 | 5282.707–6150.663 | 1.00x | 1034.000 | 1.00x | 48.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 7816.028 | 7725.141–11703.055 | 1.36x | 1575.000 | 1.52x | 224.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 58.768 | 55.894–62.464 | 1.00x | 600.000 | 1.00x | 107.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 74.923 | 71.007–92.510 | 1.27x | 1023.000 | 1.71x | 169.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 228.994 | 215.895–260.161 | 1.00x | 400.000 | 1.00x | 107.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 437.028 | 426.541–527.173 | 1.91x | 701.000 | 1.75x | 228.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 347.613 | 292.560–371.029 | 1.00x | 324.000 | 1.00x | 40.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1358.894 | 1301.648–1408.839 | 3.91x | 498.000 | 1.54x | 182.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 41916.136 | 41498.458–43328.141 | 1.00x | 4244.000 | 1.00x | 3237.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 59817.060 | 58672.558–80565.137 | 1.43x | 5931.000 | 1.40x | 4526.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2967.546 | 2928.587–3060.506 | 1.00x | 4700.000 | 1.00x | 165.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 20410.523 | 19575.466–22531.385 | 6.88x | 8315.000 | 1.77x | 254.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 9844.442 | 9257.804–10205.684 | 1.00x | 371.000 | 1.00x | 175.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 30257.347 | 29532.844–31287.731 | 3.07x | 1137.000 | 3.06x | 186.000 | 828 | 152 |
| button-native-scale-50 | 6 | plain | 477.579 | 454.103–521.985 | 1.00x | 1505.000 | 1.00x | 122.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 451.559 | 440.543–930.009 | 0.95x | 2252.000 | 1.50x | 163.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.11x | 1.60x |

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
