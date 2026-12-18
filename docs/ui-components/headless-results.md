# UI components comparison

Harness revision: `a39aaafe405f85c83ff014deef983dbbad660802`. Facet: `3f0c294cf6fef2a6a97b5293e99f6997c946ed92`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1931.447 | 1899.063–1993.997 | 1.00x | 383.000 | 1.00x | 140.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2995.677 | 2942.797–3156.827 | 1.55x | 434.000 | 1.13x | 159.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1399.465 | 1362.839–1441.490 | 1.00x | 372.000 | 1.00x | 129.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2567.202 | 2540.134–2620.501 | 1.83x | 417.000 | 1.12x | 139.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 28666.522 | 27387.483–33042.941 | 1.00x | 2101.000 | 1.00x | 199.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 59448.530 | 58577.549–64682.536 | 2.07x | 2977.000 | 1.42x | 282.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 436.070 | 424.029–461.816 | 1.00x | 12113.000 | 1.00x | 119.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1205.884 | 1154.632–1219.840 | 2.77x | 24606.000 | 2.03x | 243.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2883.321 | 2826.717–2951.684 | 1.00x | 2468.000 | 1.00x | 128.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 5589.781 | 5552.091–5687.741 | 1.94x | 4511.000 | 1.83x | 229.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3664.519 | 3414.171–4354.117 | 1.00x | 612.000 | 1.00x | 108.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 7759.949 | 7661.879–7959.715 | 2.12x | 1346.000 | 2.20x | 153.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 14694.898 | 14234.418–15997.264 | 1.00x | 1218.000 | 1.00x | 117.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 46669.923 | 46526.364–47012.752 | 3.18x | 2057.000 | 1.69x | 220.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 27675.213 | 27403.872–28461.547 | 1.00x | 4712.000 | 1.00x | 133.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 91639.035 | 90424.056–92328.508 | 3.31x | 8143.000 | 1.73x | 183.000 | 4242 | 1093 |
| mixed-scroll-300 | 50 | plain | 318.642 | 303.324–473.364 | 1.00x | 6958.000 | 1.00x | 148.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 415.779 | 406.674–555.798 | 1.30x | 13712.000 | 1.97x | 267.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1535.956 | 1496.896–1559.415 | 1.00x | 1888.000 | 1.00x | 176.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1512.803 | 1479.622–1578.912 | 0.98x | 2265.000 | 1.20x | 317.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1106.183 | 1080.987–1150.079 | 1.00x | 340.000 | 1.00x | 100.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1851.843 | 1811.668–1867.467 | 1.67x | 358.000 | 1.05x | 107.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 655.352 | 629.309–705.711 | 1.00x | 790.000 | 1.00x | 120.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 676.640 | 641.325–742.609 | 1.03x | 1262.000 | 1.60x | 189.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2903.015 | 2862.254–2956.843 | 1.00x | 746.000 | 1.00x | 210.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 9510.026 | 9468.162–10073.932 | 3.28x | 1009.000 | 1.35x | 298.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3209.089 | 3137.860–3351.046 | 1.00x | 428.000 | 1.00x | 165.000 | 211 | 52 |
| toast-stream-4 | 8 | facet | 9621.222 | 9491.255–9845.546 | 3.00x | 357.000 | 0.83x | 162.000 | 295 | 68 |
| tabs-5-5-switches | 5 | plain | 844.727 | 826.314–857.156 | 1.00x | 595.000 | 1.00x | 173.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1988.520 | 1958.447–2027.063 | 2.35x | 1397.000 | 2.35x | 294.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 27435.087 | 27188.077–28345.779 | 1.00x | 2001.000 | 1.00x | 188.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 54344.171 | 53859.062–54759.712 | 1.98x | 1609.000 | 0.80x | 376.000 | 1824 | 313 |
| navigation-5-6-cycles | 60 | plain | 20544.594 | 20230.226–21662.766 | 1.00x | 489.000 | 1.00x | 175.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 48390.840 | 47935.938–48683.222 | 2.36x | 614.000 | 1.26x | 304.000 | 2229 | 375 |
| leaderboard-100 | 6 | plain | 4445.901 | 4360.357–4550.696 | 1.00x | 8884.000 | 1.00x | 120.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 10174.147 | 9976.688–11572.833 | 2.29x | 19257.000 | 2.17x | 264.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 73.236 | 70.026–75.887 | 1.00x | 2358.000 | 1.00x | 87.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 262.485 | 250.763–280.394 | 3.58x | 5080.000 | 2.15x | 222.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 450915.165 | 443207.307–470135.290 | 1.00x | 6101.000 | 1.00x | 135.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1054854.204 | 997156.977–1073313.249 | 2.34x | 8193.000 | 1.34x | 1236.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 3071.592 | 3031.144–3132.129 | 1.00x | 699.000 | 1.00x | 188.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 12073.801 | 11783.877–13009.768 | 3.93x | 1157.000 | 1.66x | 299.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 11814.488 | 11491.033–12370.530 | 1.00x | 1081.000 | 1.00x | 149.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 19871.682 | 19644.375–20352.573 | 1.68x | 1672.000 | 1.55x | 198.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 7733.683 | 7409.274–8992.836 | 1.00x | 1158.000 | 1.00x | 119.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 9575.879 | 9516.989–10029.553 | 1.24x | 1613.000 | 1.39x | 198.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 94.199 | 90.427–96.351 | 1.00x | 640.000 | 1.00x | 108.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 102.317 | 99.708–124.440 | 1.09x | 1100.000 | 1.72x | 171.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 315.834 | 295.277–340.468 | 1.00x | 467.000 | 1.00x | 154.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 658.651 | 641.251–829.209 | 2.09x | 711.000 | 1.52x | 209.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 422.503 | 398.261–440.802 | 1.00x | 353.000 | 1.00x | 120.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1817.330 | 1773.618–1920.397 | 4.30x | 511.000 | 1.45x | 172.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 77191.310 | 76550.991–78274.825 | 1.00x | 4291.000 | 1.00x | 3211.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 104550.553 | 103823.417–105306.713 | 1.35x | 5402.000 | 1.26x | 3980.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3602.369 | 3517.513–4332.434 | 1.00x | 4954.000 | 1.00x | 158.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 31314.997 | 30305.316–33613.583 | 8.69x | 8569.000 | 1.73x | 247.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 13045.806 | 12824.903–14057.356 | 1.00x | 438.000 | 1.00x | 215.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 46747.899 | 45261.314–47451.790 | 3.58x | 1306.000 | 2.98x | 260.000 | 897 | 169 |
| button-native-scale-50 | 6 | plain | 766.311 | 734.041–798.788 | 1.00x | 1639.000 | 1.00x | 136.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 783.512 | 765.374–795.595 | 1.02x | 2404.000 | 1.47x | 163.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.16x | 1.53x |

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
