# UI components comparison

Harness revision: `25e2607021be0ad2a433b60c07677425facb15af`. Facet: `e3d2ea29a10c99e6c6a52a3df9d31dc93e7f7690`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 2009.483 | 1969.628–2109.749 | 1.00x | 367.000 | 1.00x | 125.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2952.104 | 2932.266–3011.353 | 1.47x | 439.000 | 1.20x | 120.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1447.529 | 1432.992–1532.297 | 1.00x | 348.000 | 1.00x | 97.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2832.862 | 2768.993–2898.935 | 1.96x | 418.000 | 1.20x | 156.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 32429.204 | 30390.196–36007.029 | 1.00x | 2021.000 | 1.00x | 92.000 | 6203 | 0 |
| world-markers-50 | 100 | facet | 64485.704 | 58965.813–68684.985 | 1.99x | 2984.000 | 1.48x | 226.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 387.980 | 369.936–419.189 | 1.00x | 12104.000 | 1.00x | 118.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1246.605 | 1212.592–1283.323 | 3.21x | 24598.000 | 2.03x | 268.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3109.046 | 3058.532–3147.767 | 1.00x | 2492.000 | 1.00x | 128.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 6266.645 | 6212.200–6391.367 | 2.02x | 4487.000 | 1.80x | 188.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3858.868 | 3802.797–4080.875 | 1.00x | 604.000 | 1.00x | 94.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 8644.791 | 8572.245–8845.324 | 2.24x | 1362.000 | 2.25x | 130.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 16073.790 | 15825.819–16749.474 | 1.00x | 1195.000 | 1.00x | 54.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 51103.102 | 50431.515–53395.712 | 3.18x | 2063.000 | 1.73x | 195.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 30012.389 | 29941.327–30283.383 | 1.00x | 4688.000 | 1.00x | 93.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 89318.171 | 88533.685–91849.723 | 2.98x | 8152.000 | 1.74x | 167.000 | 4244 | 1093 |
| mixed-scroll-300 | 50 | plain | 283.537 | 276.233–293.906 | 1.00x | 6902.000 | 1.00x | 125.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 374.486 | 363.886–392.519 | 1.32x | 13728.000 | 1.99x | 251.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1406.172 | 1365.867–1480.731 | 1.00x | 1848.000 | 1.00x | 129.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1389.691 | 1332.786–1498.133 | 0.99x | 2256.000 | 1.22x | 308.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1141.120 | 1127.956–1162.940 | 1.00x | 300.000 | 1.00x | 52.000 | 225 | 0 |
| text-input-200 | 200 | facet | 2054.777 | 2003.611–2102.516 | 1.80x | 343.000 | 1.14x | 93.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 690.122 | 678.280–732.049 | 1.00x | 798.000 | 1.00x | 80.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 728.754 | 708.597–753.089 | 1.06x | 1223.000 | 1.53x | 156.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 3241.803 | 3172.014–3303.457 | 1.00x | 746.000 | 1.00x | 177.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 10208.477 | 10082.433–10228.825 | 3.15x | 978.000 | 1.31x | 258.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3253.885 | 3159.290–3345.135 | 1.00x | 478.000 | 1.00x | 170.000 | 199 | 52 |
| toast-stream-4 | 8 | facet | 9559.240 | 9418.178–10131.533 | 2.94x | 333.000 | 0.70x | 115.000 | 295 | 68 |
| tabs-5-5-switches | 5 | plain | 798.874 | 777.084–872.040 | 1.00x | 579.000 | 1.00x | 155.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1928.253 | 1887.667–2012.809 | 2.41x | 1396.000 | 2.41x | 292.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 27957.591 | 27508.427–28348.538 | 1.00x | 1946.000 | 1.00x | 124.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 51873.565 | 51752.530–52714.437 | 1.86x | 1617.000 | 0.83x | 350.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 21884.769 | 21759.125–22314.657 | 1.00x | 441.000 | 1.00x | 125.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 47712.011 | 47163.772–48747.865 | 2.18x | 606.000 | 1.37x | 312.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 3933.938 | 3876.892–4559.732 | 1.00x | 8876.000 | 1.00x | 127.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 9578.305 | 9508.775–10068.234 | 2.43x | 19249.000 | 2.17x | 297.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 48.290 | 44.573–50.724 | 1.00x | 2325.000 | 1.00x | 79.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 217.625 | 208.788–237.381 | 4.51x | 5072.000 | 2.18x | 212.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 482034.163 | 454338.610–505005.318 | 1.00x | 6133.000 | 1.00x | 183.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1107048.103 | 1100784.905–1144608.152 | 2.30x | 7648.000 | 1.25x | 689.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 3027.251 | 2985.283–3232.873 | 1.00x | 684.000 | 1.00x | 164.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 11577.907 | 11456.904–12228.937 | 3.82x | 1134.000 | 1.66x | 292.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 12983.748 | 12842.406–13413.517 | 1.00x | 1089.000 | 1.00x | 108.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 21193.290 | 20988.831–22122.934 | 1.63x | 1656.000 | 1.52x | 182.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 7563.183 | 7466.253–8648.538 | 1.00x | 1159.000 | 1.00x | 136.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 11279.785 | 11087.818–11376.734 | 1.49x | 1574.000 | 1.36x | 168.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 76.733 | 73.436–102.541 | 1.00x | 617.000 | 1.00x | 92.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 94.576 | 89.927–117.669 | 1.23x | 1086.000 | 1.76x | 156.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 298.585 | 273.378–315.786 | 1.00x | 443.000 | 1.00x | 116.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 632.665 | 618.028–828.889 | 2.12x | 722.000 | 1.63x | 225.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 381.749 | 371.367–402.545 | 1.00x | 329.000 | 1.00x | 88.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1767.241 | 1733.599–2319.457 | 4.63x | 527.000 | 1.60x | 195.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 76872.010 | 76124.211–79136.145 | 1.00x | 4315.000 | 1.00x | 3252.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 105107.288 | 103586.107–107389.178 | 1.37x | 5442.000 | 1.26x | 4012.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3566.115 | 3514.337–4078.647 | 1.00x | 4922.000 | 1.00x | 134.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 29498.528 | 28486.665–29997.445 | 8.27x | 8569.000 | 1.74x | 255.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 13360.854 | 13299.199–13826.709 | 1.00x | 409.000 | 1.00x | 176.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 42286.837 | 41953.277–43112.370 | 3.16x | 1299.000 | 3.18x | 252.000 | 901 | 169 |
| button-native-scale-50 | 6 | plain | 781.311 | 698.538–1132.514 | 1.00x | 1607.000 | 1.00x | 99.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 801.117 | 777.495–858.344 | 1.03x | 2380.000 | 1.48x | 179.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.20x | 1.55x |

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
