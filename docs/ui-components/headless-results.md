# UI components comparison

Harness revision: `66cb7612279a8093ad9cca63fa365b3ae6050a6c`. Facet: `466879adf05b943fa15e183b12721f3758cf3e9a`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1588.383 | 1525.084–1628.406 | 1.00x | 303.000 | 1.00x | 124.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2807.461 | 2663.142–2984.319 | 1.77x | 404.000 | 1.33x | 145.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1372.914 | 1357.703–1399.433 | 1.00x | 339.000 | 1.00x | 138.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 3104.097 | 2999.394–3177.409 | 2.26x | 375.000 | 1.11x | 144.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 31736.267 | 30612.470–37241.356 | 1.00x | 1372.000 | 1.00x | 131.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 83222.194 | 79791.183–88522.670 | 2.62x | 2492.000 | 1.82x | 255.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 393.912 | 372.873–410.982 | 1.00x | 6321.000 | 1.00x | 174.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1204.883 | 1191.402–1236.006 | 3.06x | 17511.000 | 2.77x | 280.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2490.222 | 2441.274–2593.510 | 1.00x | 1546.000 | 1.00x | 194.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 4935.930 | 4836.445–5017.556 | 1.98x | 3691.000 | 2.39x | 215.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 2580.576 | 2542.373–2597.294 | 1.00x | 451.000 | 1.00x | 69.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 5980.309 | 5962.554–6080.470 | 2.32x | 1201.000 | 2.66x | 148.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 10569.685 | 10415.661–10726.722 | 1.00x | 643.000 | 1.00x | 111.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 42141.028 | 41740.232–42859.916 | 3.99x | 1672.000 | 2.60x | 145.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 21859.754 | 21584.457–21955.096 | 1.00x | 3123.000 | 1.00x | 118.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 77806.268 | 74348.505–84851.954 | 3.56x | 6862.000 | 2.20x | 171.000 | 4244 | 1093 |
| mixed-scroll-300 | 50 | plain | 263.137 | 254.885–268.426 | 1.00x | 4265.000 | 1.00x | 157.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 369.359 | 364.321–395.528 | 1.40x | 10799.000 | 2.53x | 267.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1300.267 | 1267.548–1331.194 | 1.00x | 1365.000 | 1.00x | 188.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1288.008 | 1167.957–1306.086 | 0.99x | 1945.000 | 1.42x | 255.000 | 37 | 0 |
| text-input-200 | 200 | plain | 1243.882 | 1229.574–1323.822 | 1.00x | 301.000 | 1.00x | 110.000 | 225 | 0 |
| text-input-200 | 200 | facet | 2254.266 | 2046.486–2315.150 | 1.81x | 348.000 | 1.16x | 126.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 605.843 | 584.285–624.859 | 1.00x | 571.000 | 1.00x | 118.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 603.577 | 571.710–631.065 | 1.00x | 1037.000 | 1.82x | 96.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2096.060 | 2022.279–2132.148 | 1.00x | 602.000 | 1.00x | 181.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 6780.821 | 6725.469–6864.696 | 3.24x | 918.000 | 1.52x | 313.000 | 305 | 0 |
| toast-stream-4 | 8 | plain | 2913.953 | 2854.834–2974.802 | 1.00x | 311.000 | 1.00x | 102.000 | 226 | 52 |
| toast-stream-4 | 8 | facet | 8425.764 | 8179.787–8606.018 | 2.89x | 359.000 | 1.15x | 182.000 | 283 | 68 |
| tabs-5-5-switches | 5 | plain | 865.062 | 838.802–876.533 | 1.00x | 486.000 | 1.00x | 199.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 2127.697 | 2041.756–2186.467 | 2.46x | 1270.000 | 2.61x | 254.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 21550.780 | 21493.915–22114.043 | 1.00x | 1575.000 | 1.00x | 184.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 46091.377 | 45872.525–46808.662 | 2.14x | 1406.000 | 0.89x | 323.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 16631.765 | 16529.574–16946.189 | 1.00x | 342.000 | 1.00x | 142.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 41004.780 | 40490.942–41250.095 | 2.47x | 502.000 | 1.47x | 242.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 4172.962 | 4136.193–4526.043 | 1.00x | 4928.000 | 1.00x | 146.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 10328.378 | 9985.385–11407.330 | 2.48x | 14990.000 | 3.04x | 293.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 46.319 | 44.657–48.270 | 1.00x | 1451.000 | 1.00x | 104.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 247.735 | 238.256–257.937 | 5.35x | 3926.000 | 2.71x | 232.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 312800.321 | 310057.774–319039.987 | 1.00x | 2184.000 | 1.00x | 120.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 894230.238 | 888188.175–900097.606 | 2.86x | 5512.000 | 2.52x | 226.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 2112.336 | 2076.081–2406.131 | 1.00x | 611.000 | 1.00x | 198.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 8851.421 | 8820.826–8996.671 | 4.19x | 1030.000 | 1.69x | 250.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 9409.225 | 9243.511–9855.781 | 1.00x | 734.000 | 1.00x | 109.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 16977.262 | 16628.981–17121.555 | 1.80x | 1359.000 | 1.85x | 90.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 5452.907 | 5037.768–6701.355 | 1.00x | 841.000 | 1.00x | 121.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 7251.477 | 7153.458–7568.617 | 1.33x | 1403.000 | 1.67x | 141.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 40.181 | 38.659–42.013 | 1.00x | 387.000 | 1.00x | 107.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 77.437 | 73.351–90.817 | 1.93x | 868.000 | 2.24x | 109.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 348.883 | 338.904–412.285 | 1.00x | 398.000 | 1.00x | 152.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 730.195 | 721.376–1416.861 | 2.09x | 661.000 | 1.66x | 243.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 412.465 | 399.592–428.506 | 1.00x | 297.000 | 1.00x | 106.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1845.629 | 1775.928–2265.289 | 4.47x | 493.000 | 1.66x | 192.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 59184.607 | 57827.384–62883.364 | 1.00x | 3922.000 | 1.00x | 2865.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 82826.799 | 82122.372–88303.236 | 1.40x | 5062.000 | 1.29x | 3644.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3277.517 | 3237.969–3447.220 | 1.00x | 3133.000 | 1.00x | 133.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 24719.786 | 24385.732–25734.775 | 7.54x | 6684.000 | 2.13x | 265.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 11670.946 | 11450.400–11783.645 | 1.00x | 401.000 | 1.00x | 224.000 | 1284 | 163 |
| modal-on-modal | 12 | facet | 39035.418 | 38245.670–39253.797 | 3.34x | 1239.000 | 3.09x | 279.000 | 899 | 169 |
| button-native-scale-50 | 6 | plain | 378.733 | 365.342–402.339 | 1.00x | 1044.000 | 1.00x | 129.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 367.126 | 361.687–379.514 | 0.97x | 1913.000 | 1.83x | 173.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.36x | 1.86x |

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
