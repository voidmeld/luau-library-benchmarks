# UI components comparison

Harness revision: `b6ecf2d1a1d5f0c9bb5881fd39c4cf9e8f1dda58`. Facet: `25155e5d27433cab8f70c46baf510dd514512033`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1567.607 | 1515.390–1596.289 | 1.00x | 335.000 | 1.00x | 140.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2912.705 | 2840.778–2998.952 | 1.86x | 403.000 | 1.20x | 168.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1287.428 | 1273.504–1310.006 | 1.00x | 306.000 | 1.00x | 106.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2986.927 | 2964.364–3654.427 | 2.32x | 384.000 | 1.25x | 143.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 32016.982 | 31600.906–37970.694 | 1.00x | 1406.000 | 1.00x | 157.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 89618.152 | 78664.650–97896.710 | 2.80x | 1712.000 | 1.22x | 0.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 397.185 | 383.655–416.704 | 1.00x | 6282.000 | 1.00x | 161.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1002.546 | 969.787–1027.602 | 2.52x | 17335.000 | 2.76x | 264.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2842.614 | 2775.065–2903.594 | 1.00x | 1537.000 | 1.00x | 146.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 5493.467 | 5441.640–5748.662 | 1.93x | 3683.000 | 2.40x | 231.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3663.211 | 3608.860–3949.606 | 1.00x | 467.000 | 1.00x | 85.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 9028.588 | 8887.194–9977.877 | 2.46x | 1210.000 | 2.59x | 171.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 14810.257 | 14728.383–14979.893 | 1.00x | 643.000 | 1.00x | 103.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 50909.232 | 50626.553–51924.028 | 3.44x | 1686.000 | 2.62x | 169.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 30860.143 | 30519.537–31777.063 | 1.00x | 2923.000 | 1.00x | 98.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 96515.496 | 95551.018–100193.028 | 3.13x | 6509.000 | 2.23x | 194.000 | 4244 | 1093 |
| mixed-scroll-300 | 50 | plain | 261.827 | 255.798–270.119 | 1.00x | 4282.000 | 1.00x | 173.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 364.776 | 356.844–373.620 | 1.39x | 10551.000 | 2.46x | 267.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1330.078 | 1310.179–1408.043 | 1.00x | 1365.000 | 1.00x | 188.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1317.319 | 1309.317–1365.560 | 0.99x | 1938.000 | 1.42x | 264.000 | 37 | 0 |
| text-input-200 | 200 | plain | 1134.307 | 1121.837–1219.442 | 1.00x | 285.000 | 1.00x | 98.000 | 225 | 0 |
| text-input-200 | 200 | facet | 2058.581 | 2030.820–2139.304 | 1.81x | 341.000 | 1.20x | 127.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 749.148 | 730.992–758.279 | 1.00x | 562.000 | 1.00x | 110.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 753.729 | 723.996–876.725 | 1.01x | 1070.000 | 1.90x | 160.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2771.292 | 2722.109–2806.684 | 1.00x | 625.000 | 1.00x | 196.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 7243.980 | 7141.268–7312.880 | 2.61x | 918.000 | 1.47x | 297.000 | 305 | 0 |
| toast-stream-4 | 8 | plain | 3334.527 | 3269.211–3472.070 | 1.00x | 342.000 | 1.00x | 150.000 | 220 | 52 |
| toast-stream-4 | 8 | facet | 9822.704 | 9577.388–10127.200 | 2.95x | 351.000 | 1.03x | 183.000 | 283 | 68 |
| tabs-5-5-switches | 5 | plain | 939.426 | 906.835–977.587 | 1.00x | 485.000 | 1.00x | 198.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 2219.108 | 2156.572–2277.378 | 2.36x | 1256.000 | 2.59x | 233.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 22819.913 | 22217.799–23957.450 | 1.00x | 1567.000 | 1.00x | 168.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 46807.959 | 45904.388–51104.288 | 2.05x | 1405.000 | 0.90x | 322.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 22614.200 | 22343.053–22807.431 | 1.00x | 367.000 | 1.00x | 166.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 48506.196 | 47749.010–50552.922 | 2.14x | 494.000 | 1.35x | 233.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 3881.394 | 3710.372–4210.118 | 1.00x | 4951.000 | 1.00x | 162.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 9390.890 | 8952.284–10710.533 | 2.42x | 14739.000 | 2.98x | 294.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 41.311 | 39.412–45.130 | 1.00x | 1428.000 | 1.00x | 101.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 222.866 | 216.907–234.518 | 5.39x | 4014.000 | 2.81x | 248.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 508051.497 | 503654.413–529758.649 | 1.00x | 2184.000 | 1.00x | 128.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1387090.657 | 1380086.783–1457472.667 | 2.73x | 5520.000 | 2.53x | 218.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 2289.976 | 2235.657–2345.969 | 1.00x | 611.000 | 1.00x | 198.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 10001.080 | 9554.319–11042.190 | 4.37x | 1037.000 | 1.70x | 250.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 11785.892 | 11674.916–12249.492 | 1.00x | 735.000 | 1.00x | 150.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 19925.842 | 19750.734–20081.781 | 1.69x | 1446.000 | 1.97x | 154.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 8604.415 | 8415.392–8835.958 | 1.00x | 840.000 | 1.00x | 113.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 12931.106 | 12691.418–16326.815 | 1.50x | 1410.000 | 1.68x | 148.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 43.261 | 39.544–44.623 | 1.00x | 363.000 | 1.00x | 96.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 84.658 | 80.450–108.523 | 1.96x | 878.000 | 2.42x | 133.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 347.548 | 338.291–359.140 | 1.00x | 358.000 | 1.00x | 124.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 700.297 | 684.898–715.925 | 2.01x | 615.000 | 1.72x | 195.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 402.462 | 386.589–512.504 | 1.00x | 305.000 | 1.00x | 114.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1638.141 | 1568.228–1678.170 | 4.07x | 492.000 | 1.61x | 201.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 59959.592 | 59319.476–62561.859 | 1.00x | 3922.000 | 1.00x | 2864.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 86403.456 | 85080.770–86865.538 | 1.44x | 5070.000 | 1.29x | 3649.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2666.496 | 2633.728–2779.992 | 1.00x | 3165.000 | 1.00x | 150.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 19118.566 | 18799.858–19336.697 | 7.17x | 6676.000 | 2.11x | 257.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 10732.411 | 10593.246–10929.581 | 1.00x | 409.000 | 1.00x | 235.000 | 1284 | 163 |
| modal-on-modal | 12 | facet | 35061.470 | 34432.223–35822.630 | 3.27x | 1211.000 | 2.96x | 265.000 | 899 | 169 |
| button-native-scale-50 | 6 | plain | 515.829 | 504.263–541.677 | 1.00x | 1047.000 | 1.00x | 130.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 520.216 | 475.640–541.427 | 1.01x | 1936.000 | 1.85x | 189.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.30x | 1.84x |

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
