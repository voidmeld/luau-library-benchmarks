# UI components comparison

Harness revision: `c9bc9459d1e610fa087d3224558aa3a46da6cc51`. Facet: `8d6f87d8530f5525272996e3c80bdcf40a170de7`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1816.184 | 1742.934–2034.013 | 1.00x | 369.000 | 1.00x | 78.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2838.789 | 2677.616–2900.733 | 1.56x | 428.000 | 1.16x | 136.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1506.606 | 1444.333–1563.161 | 1.00x | 350.000 | 1.00x | 97.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2484.655 | 2354.278–2665.338 | 1.65x | 427.000 | 1.22x | 124.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 33665.884 | 31336.245–37194.216 | 1.00x | 2351.000 | 1.00x | 212.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 68579.895 | 64162.157–78534.295 | 2.04x | 3335.000 | 1.42x | 279.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 524.442 | 487.587–545.093 | 1.00x | 12298.000 | 1.00x | 121.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1173.973 | 1148.486–1193.473 | 2.24x | 25003.000 | 2.03x | 214.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3532.057 | 3426.106–3744.878 | 1.00x | 2546.000 | 1.00x | 128.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 6395.382 | 6305.988–6520.341 | 1.81x | 4770.000 | 1.87x | 239.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3824.018 | 3740.862–5153.837 | 1.00x | 606.000 | 1.00x | 86.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 7636.358 | 7415.684–8422.996 | 2.00x | 1385.000 | 2.29x | 164.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 13399.577 | 13029.458–14471.226 | 1.00x | 1216.000 | 1.00x | 102.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 46259.569 | 45838.082–46945.395 | 3.45x | 2139.000 | 1.76x | 220.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 26364.143 | 25066.743–27137.271 | 1.00x | 4727.000 | 1.00x | 117.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 88451.890 | 85945.162–89607.966 | 3.36x | 8420.000 | 1.78x | 159.000 | 4244 | 1093 |
| mixed-scroll-300 | 50 | plain | 292.572 | 286.103–330.489 | 1.00x | 7037.000 | 1.00x | 123.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 399.834 | 385.012–506.525 | 1.37x | 14135.000 | 2.01x | 244.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1438.053 | 1391.623–1559.125 | 1.00x | 1926.000 | 1.00x | 186.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1392.904 | 1347.285–1419.024 | 0.97x | 2338.000 | 1.21x | 327.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1193.293 | 1125.901–1291.241 | 1.00x | 326.000 | 1.00x | 85.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1809.173 | 1787.040–1845.398 | 1.52x | 378.000 | 1.16x | 124.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 710.794 | 689.462–722.922 | 1.00x | 778.000 | 1.00x | 81.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 693.678 | 673.618–754.259 | 0.98x | 1337.000 | 1.72x | 215.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2994.604 | 2915.725–3067.394 | 1.00x | 734.000 | 1.00x | 180.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 7677.279 | 7447.752–7854.777 | 2.56x | 1034.000 | 1.41x | 316.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3048.546 | 2948.485–3188.137 | 1.00x | 367.000 | 1.00x | 117.000 | 214 | 52 |
| toast-stream-4 | 8 | facet | 8725.162 | 8616.408–8850.342 | 2.86x | 332.000 | 0.90x | 139.000 | 283 | 68 |
| tabs-5-5-switches | 5 | plain | 827.991 | 800.219–852.227 | 1.00x | 576.000 | 1.00x | 156.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1964.388 | 1922.094–2489.011 | 2.37x | 1421.000 | 2.47x | 273.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 25385.935 | 24308.126–26297.352 | 1.00x | 1979.000 | 1.00x | 126.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 47909.455 | 47002.645–49518.406 | 1.89x | 1634.000 | 0.83x | 363.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 18642.526 | 17610.537–19192.267 | 1.00x | 442.000 | 1.00x | 135.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 43234.622 | 41975.749–47241.616 | 2.32x | 632.000 | 1.43x | 319.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 4452.146 | 4269.320–5296.593 | 1.00x | 8874.000 | 1.00x | 136.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 10276.497 | 9716.280–13151.109 | 2.31x | 19689.000 | 2.22x | 292.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 68.663 | 67.361–71.428 | 1.00x | 2428.000 | 1.00x | 55.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 271.430 | 246.583–309.918 | 3.95x | 5280.000 | 2.17x | 190.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 402587.311 | 394230.975–411264.962 | 1.00x | 6212.000 | 1.00x | 151.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 974870.930 | 956822.161–1020966.606 | 2.42x | 7809.000 | 1.26x | 693.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 2847.432 | 2776.044–2950.588 | 1.00x | 739.000 | 1.00x | 214.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 10769.782 | 10526.694–12911.046 | 3.78x | 1168.000 | 1.58x | 277.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 10533.315 | 10113.110–11455.117 | 1.00x | 1060.000 | 1.00x | 112.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 17851.901 | 16935.848–18134.779 | 1.69x | 1742.000 | 1.64x | 225.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 7369.374 | 6931.512–7942.780 | 1.00x | 1190.000 | 1.00x | 120.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 10047.719 | 9778.343–10231.137 | 1.36x | 1685.000 | 1.42x | 225.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 88.333 | 84.287–105.540 | 1.00x | 617.000 | 1.00x | 92.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 97.377 | 86.701–110.547 | 1.10x | 1136.000 | 1.84x | 178.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 328.506 | 276.337–387.566 | 1.00x | 471.000 | 1.00x | 107.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 566.986 | 522.780–732.748 | 1.73x | 706.000 | 1.50x | 195.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 416.650 | 411.401–429.639 | 1.00x | 353.000 | 1.00x | 121.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1730.925 | 1605.556–1768.382 | 4.15x | 495.000 | 1.40x | 158.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 58074.600 | 57319.330–63317.962 | 1.00x | 4410.000 | 1.00x | 3277.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 83619.969 | 80954.812–85135.509 | 1.44x | 5645.000 | 1.28x | 4139.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2884.028 | 2832.179–3289.781 | 1.00x | 5108.000 | 1.00x | 134.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 24428.949 | 23712.296–25244.611 | 8.47x | 8847.000 | 1.73x | 259.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 11026.750 | 10835.021–11689.261 | 1.00x | 434.000 | 1.00x | 225.000 | 1284 | 163 |
| modal-on-modal | 12 | facet | 36218.271 | 35307.095–38382.261 | 3.28x | 1321.000 | 3.04x | 222.000 | 899 | 169 |
| button-native-scale-50 | 6 | plain | 723.593 | 695.300–741.660 | 1.00x | 1643.000 | 1.00x | 115.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 736.432 | 712.156–753.369 | 1.02x | 2498.000 | 1.52x | 189.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.10x | 1.58x |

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
