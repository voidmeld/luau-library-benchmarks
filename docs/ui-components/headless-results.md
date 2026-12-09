# UI components comparison

Harness revision: `dee239332b39c526879cedbefb9221e0bf832980`. Facet: `2208cb1dc8877ce0d4817d5643bd1a71480d4d94`.

Measured on 2026-12-09 (UTC) on `ubuntu-latest` in [Library comparison run 48277754161](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/48277754161). [Run 48291176434](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/48291176434) also ran the same UI comparison.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1733.947 | 1648.818–1809.110 | 1.00x | 364.000 | 1.00x | 148.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 11359.334 | 10870.756–23627.400 | 6.55x | 1986.000 | 5.46x | 172.000 | 1543 | 505 |
| hud-60-frames | 60 | plain | 1160.191 | 1090.667–2285.961 | 1.00x | 296.000 | 1.00x | 78.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2031.998 | 1963.154–2109.585 | 1.75x | 2000.000 | 6.76x | 165.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 22472.189 | 22137.213–26880.493 | 1.00x | 2030.000 | 1.00x | 211.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 49900.730 | 47946.891–55380.401 | 2.22x | 4528.000 | 2.23x | 251.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 381.216 | 364.410–387.946 | 1.00x | 11463.000 | 1.00x | 159.000 | 0 | 0 |
| inventory-500 | 40 | facet | 937.796 | 894.630–966.218 | 2.46x | 24999.000 | 2.18x | 233.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2487.080 | 2447.210–2540.501 | 1.00x | 2405.000 | 1.00x | 160.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 6529.997 | 6332.643–6684.439 | 2.63x | 5927.000 | 2.46x | 219.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 2925.469 | 2755.713–3201.657 | 1.00x | 573.000 | 1.00x | 85.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 6281.129 | 6131.223–6452.468 | 2.15x | 2963.000 | 5.17x | 167.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 12648.838 | 12409.096–13053.149 | 1.00x | 1144.000 | 1.00x | 111.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 34641.320 | 34376.660–35368.839 | 2.74x | 3747.000 | 3.28x | 155.000 | 2250 | 250 |
| card-collection-60 | 1 | plain | 23324.016 | 23054.890–23794.116 | 1.00x | 4454.000 | 1.00x | 166.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 64754.639 | 63930.565–66926.218 | 2.78x | 9250.000 | 2.08x | 126.000 | 4209 | 1082 |
| mixed-scroll-300 | 50 | plain | 243.637 | 227.413–307.314 | 1.00x | 6656.000 | 1.00x | 164.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 323.138 | 311.460–340.154 | 1.33x | 14567.000 | 2.19x | 254.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1196.086 | 1181.023–1390.920 | 1.00x | 1770.000 | 1.00x | 152.000 | 74 | 4 |
| settings-17-values | 17 | facet | 2280.423 | 2195.614–2336.828 | 1.91x | 3638.000 | 2.06x | 279.000 | 29 | 0 |
| text-input-200 | 200 | plain | 845.456 | 826.487–899.167 | 1.00x | 324.000 | 1.00x | 100.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1378.120 | 1359.381–1419.042 | 1.63x | 1986.000 | 6.13x | 123.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 495.758 | 478.493–548.638 | 1.00x | 726.000 | 1.00x | 89.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 480.596 | 465.153–490.290 | 0.97x | 2812.000 | 3.87x | 156.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2179.190 | 2137.787–2196.616 | 1.00x | 660.000 | 1.00x | 161.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 8427.804 | 8308.263–8562.387 | 3.87x | 2495.000 | 3.78x | 308.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 2858.947 | 2402.577–2904.996 | 1.00x | 439.000 | 1.00x | 168.000 | 214 | 52 |
| toast-stream-4 | 8 | facet | 6982.291 | 6867.198–7480.944 | 2.44x | 2025.000 | 4.61x | 178.000 | 269 | 59 |
| tabs-5-5-switches | 5 | plain | 689.471 | 657.202–729.181 | 1.00x | 528.000 | 1.00x | 130.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 2535.288 | 2232.772–3227.524 | 3.68x | 2887.000 | 5.47x | 242.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 20547.378 | 20229.528–21443.671 | 1.00x | 1945.000 | 1.00x | 179.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 36962.615 | 35614.773–37815.163 | 1.80x | 3204.000 | 1.65x | 333.000 | 1770 | 295 |
| navigation-5-6-cycles | 60 | plain | 16267.314 | 16115.394–16798.636 | 1.00x | 378.000 | 1.00x | 150.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 33493.095 | 32626.846–34227.944 | 2.06x | 2299.000 | 6.08x | 260.000 | 2184 | 360 |
| leaderboard-100 | 6 | plain | 3223.037 | 3118.309–3403.810 | 1.00x | 8334.000 | 1.00x | 151.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 7156.686 | 6949.684–7937.045 | 2.22x | 19671.000 | 2.36x | 275.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 45.479 | 42.935–57.476 | 1.00x | 2296.000 | 1.00x | 79.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 364.410 | 350.409–428.417 | 8.01x | 6479.000 | 2.82x | 268.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 369870.398 | 332596.872–378841.743 | 1.00x | 5949.000 | 1.00x | 151.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 713303.591 | 706808.872–718575.136 | 1.93x | 9263.000 | 1.56x | 679.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2348.396 | 2313.032–2485.392 | 1.00x | 689.000 | 1.00x | 196.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 11725.803 | 11178.566–14901.677 | 4.99x | 2715.000 | 3.94x | 260.000 | 533 | 48 |
| input-type-switch-20 | 20 | plain | 9157.248 | 8644.375–9414.717 | 1.00x | 1048.000 | 1.00x | 98.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 14030.828 | 13807.902–14313.274 | 1.53x | 3283.000 | 3.13x | 155.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 5241.207 | 5075.727–6027.095 | 1.00x | 1113.000 | 1.00x | 135.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 7300.863 | 7038.628–9241.283 | 1.39x | 3131.000 | 2.81x | 158.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 54.682 | 51.277–64.728 | 1.00x | 593.000 | 1.00x | 66.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 1471.061 | 1437.371–1514.307 | 26.90x | 2692.000 | 4.54x | 115.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 216.808 | 198.740–247.724 | 1.00x | 434.000 | 1.00x | 154.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 448.428 | 425.252–484.171 | 2.07x | 2280.000 | 5.25x | 218.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 294.215 | 268.075–329.327 | 1.00x | 332.000 | 1.00x | 121.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1104.448 | 1032.789–1174.793 | 3.75x | 2157.000 | 6.50x | 153.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 40316.869 | 39939.700–40850.955 | 1.00x | 4420.000 | 1.00x | 3350.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 54667.107 | 53658.034–56074.361 | 1.36x | 12375.000 | 2.80x | 4504.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2706.997 | 2645.905–2865.677 | 1.00x | 4643.000 | 1.00x | 173.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 18978.275 | 18127.841–19618.182 | 7.01x | 9633.000 | 2.07x | 246.000 | 1023 | 138 |
| modal-on-modal | 12 | plain | 9787.577 | 9294.413–17739.028 | 1.00x | 414.000 | 1.00x | 184.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 28596.170 | 27735.159–29573.214 | 2.92x | 2798.000 | 6.76x | 243.000 | 784 | 137 |
| button-native-scale-50 | 6 | plain | 444.250 | 427.947–450.290 | 1.00x | 1617.000 | 1.00x | 106.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 433.754 | 394.004–452.914 | 0.98x | 3838.000 | 2.37x | 144.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.60x | 3.39x |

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
