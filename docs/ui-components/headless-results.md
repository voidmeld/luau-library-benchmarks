# UI components comparison

Harness revision: `b7863233d3264b3cb3e7b77409f7a2deea9cc192`. Facet: `da40f6ab4c96ec7bc98150797572fb679577849b`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1668.446 | 1617.899–1726.161 | 1.00x | 316.000 | 1.00x | 116.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 3017.516 | 2963.165–3101.640 | 1.81x | 399.000 | 1.26x | 168.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1250.352 | 1243.522–1267.689 | 1.00x | 320.000 | 1.00x | 129.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2404.458 | 2348.663–2422.957 | 1.92x | 380.000 | 1.19x | 142.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 35977.119 | 35187.345–41447.241 | 1.00x | 1450.000 | 1.00x | 148.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 86595.316 | 84443.844–92794.810 | 2.41x | 2530.000 | 1.74x | 262.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 404.875 | 390.633–412.520 | 1.00x | 6318.000 | 1.00x | 152.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1048.451 | 1017.604–1056.644 | 2.59x | 17265.000 | 2.73x | 263.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2443.504 | 2396.745–2513.119 | 1.00x | 1541.000 | 1.00x | 152.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 4689.144 | 4585.399–4955.583 | 1.92x | 3616.000 | 2.35x | 230.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3299.446 | 3261.900–3384.942 | 1.00x | 448.000 | 1.00x | 64.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 6694.673 | 6626.512–7347.301 | 2.03x | 1207.000 | 2.69x | 179.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 11444.125 | 11035.966–11915.447 | 1.00x | 641.000 | 1.00x | 110.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 35439.406 | 34668.172–36144.360 | 3.10x | 1656.000 | 2.58x | 156.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 20802.485 | 20505.082–21299.171 | 1.00x | 2960.000 | 1.00x | 140.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 75843.163 | 75396.000–79388.720 | 3.65x | 6488.000 | 2.19x | 193.000 | 4244 | 1093 |
| mixed-scroll-300 | 50 | plain | 304.432 | 297.782–346.165 | 1.00x | 4253.000 | 1.00x | 156.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 425.876 | 409.602–434.770 | 1.40x | 10372.000 | 2.44x | 272.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1530.735 | 1497.313–1555.432 | 1.00x | 1336.000 | 1.00x | 170.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1416.853 | 1371.578–1447.760 | 0.93x | 1934.000 | 1.45x | 270.000 | 29 | 0 |
| text-input-200 | 200 | plain | 946.348 | 934.970–2030.142 | 1.00x | 282.000 | 1.00x | 93.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1512.706 | 1496.743–1535.471 | 1.60x | 348.000 | 1.23x | 117.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 820.431 | 809.931–842.331 | 1.00x | 544.000 | 1.00x | 100.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 825.520 | 817.184–841.189 | 1.01x | 1040.000 | 1.91x | 159.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2345.816 | 2233.286–2427.580 | 1.00x | 637.000 | 1.00x | 211.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 6645.357 | 6358.533–7221.515 | 2.83x | 897.000 | 1.41x | 295.000 | 305 | 0 |
| toast-stream-4 | 8 | plain | 2937.688 | 2866.653–3106.599 | 1.00x | 375.000 | 1.00x | 165.000 | 217 | 52 |
| toast-stream-4 | 8 | facet | 8849.219 | 8676.824–9039.000 | 3.01x | 359.000 | 0.96x | 174.000 | 283 | 68 |
| tabs-5-5-switches | 5 | plain | 733.419 | 722.402–759.829 | 1.00x | 474.000 | 1.00x | 173.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1782.750 | 1737.413–1858.024 | 2.43x | 1243.000 | 2.62x | 246.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 22600.782 | 21033.639–23609.250 | 1.00x | 1554.000 | 1.00x | 182.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 44887.825 | 44032.927–46881.557 | 1.99x | 1403.000 | 0.90x | 321.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 16395.951 | 16123.063–17016.699 | 1.00x | 364.000 | 1.00x | 173.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 38469.399 | 37667.901–50618.671 | 2.35x | 509.000 | 1.40x | 245.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 3211.912 | 3126.375–3294.105 | 1.00x | 4919.000 | 1.00x | 153.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 8246.475 | 8025.614–8967.436 | 2.57x | 14858.000 | 3.02x | 291.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 44.346 | 38.768–45.879 | 1.00x | 1448.000 | 1.00x | 103.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 249.865 | 226.230–272.547 | 5.63x | 3888.000 | 2.69x | 231.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 353588.360 | 347073.919–402708.468 | 1.00x | 2191.000 | 1.00x | 128.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 985308.096 | 956511.113–1005288.937 | 2.79x | 6338.000 | 2.89x | 1202.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 2327.748 | 2290.903–2355.279 | 1.00x | 610.000 | 1.00x | 195.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 9834.806 | 9706.273–11183.336 | 4.23x | 1033.000 | 1.69x | 248.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 14991.944 | 14833.549–15535.858 | 1.00x | 709.000 | 1.00x | 101.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 31452.207 | 31066.587–32062.936 | 2.10x | 1409.000 | 1.99x | 169.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 5982.023 | 5663.476–6316.034 | 1.00x | 838.000 | 1.00x | 120.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 14338.104 | 14167.258–14722.761 | 2.40x | 1367.000 | 1.63x | 147.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 41.923 | 40.440–47.591 | 1.00x | 389.000 | 1.00x | 54.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 82.222 | 79.428–87.820 | 1.96x | 858.000 | 2.21x | 116.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 290.709 | 276.267–308.796 | 1.00x | 386.000 | 1.00x | 147.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 575.870 | 559.686–602.720 | 1.98x | 635.000 | 1.65x | 218.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 373.915 | 364.532–384.221 | 1.00x | 302.000 | 1.00x | 105.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1487.569 | 1465.943–1516.472 | 3.98x | 491.000 | 1.63x | 193.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 48903.719 | 47152.519–49646.990 | 1.00x | 3904.000 | 1.00x | 2843.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 72038.681 | 69654.184–85580.135 | 1.47x | 5022.000 | 1.29x | 3587.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2757.852 | 2726.424–3094.336 | 1.00x | 3174.000 | 1.00x | 156.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 19866.216 | 19569.496–20340.904 | 7.20x | 6624.000 | 2.09x | 252.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 15426.898 | 15397.804–15771.581 | 1.00x | 429.000 | 1.00x | 240.000 | 1284 | 163 |
| modal-on-modal | 12 | facet | 47636.343 | 46807.707–48681.221 | 3.09x | 1225.000 | 2.86x | 254.000 | 899 | 169 |
| button-native-scale-50 | 6 | plain | 453.473 | 447.995–463.798 | 1.00x | 1048.000 | 1.00x | 129.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 454.063 | 448.015–475.806 | 1.00x | 1906.000 | 1.82x | 196.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.31x | 1.85x |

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
