# UI components comparison

Harness revision: `6a63d034fcc5e93d6de9ad4d4f9bdbe15e60be45`. Facet: `2c0ebbadc3865a3ced24bd9473302e8c225e0261`.

Measured on 2026-12-17 (UTC) on `ubuntu-latest` in [Library comparison run 50125683870](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/50125683870).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1582.259 | 1480.455–1660.447 | 1.00x | 382.000 | 1.00x | 139.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2641.729 | 2580.196–3053.611 | 1.67x | 415.000 | 1.09x | 111.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1086.074 | 1025.268–1117.798 | 1.00x | 340.000 | 1.00x | 89.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 1857.581 | 1813.014–1977.342 | 1.71x | 416.000 | 1.22x | 155.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 20644.568 | 20111.383–23211.625 | 1.00x | 2087.000 | 1.00x | 212.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 49695.863 | 45383.360–58261.419 | 2.41x | 3032.000 | 1.45x | 290.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 403.209 | 390.460–486.304 | 1.00x | 12113.000 | 1.00x | 159.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1031.337 | 981.562–1061.793 | 2.56x | 24623.000 | 2.03x | 236.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2113.189 | 2046.588–2171.446 | 1.00x | 2436.000 | 1.00x | 106.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 4088.968 | 3976.459–4241.319 | 1.93x | 4511.000 | 1.85x | 237.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 2403.551 | 2283.839–2748.995 | 1.00x | 603.000 | 1.00x | 100.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 5908.320 | 5836.521–6042.984 | 2.46x | 1360.000 | 2.26x | 171.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 10444.616 | 10016.580–11296.592 | 1.00x | 1179.000 | 1.00x | 79.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 34772.840 | 32601.531–37035.595 | 3.33x | 2039.000 | 1.73x | 227.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 19937.279 | 19346.007–44393.611 | 1.00x | 4728.000 | 1.00x | 157.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 68553.034 | 66668.269–79862.888 | 3.44x | 8154.000 | 1.72x | 194.000 | 4242 | 1093 |
| mixed-scroll-300 | 50 | plain | 211.411 | 182.517–298.642 | 1.00x | 6974.000 | 1.00x | 180.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 298.132 | 273.114–403.111 | 1.41x | 13703.000 | 1.96x | 227.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1180.754 | 1131.841–1262.388 | 1.00x | 1881.000 | 1.00x | 120.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1178.480 | 1129.276–1467.487 | 1.00x | 2264.000 | 1.20x | 312.000 | 29 | 0 |
| text-input-200 | 200 | plain | 753.929 | 730.564–766.448 | 1.00x | 340.000 | 1.00x | 101.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1264.439 | 1229.807–1291.901 | 1.68x | 358.000 | 1.05x | 115.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 485.813 | 470.791–500.717 | 1.00x | 790.000 | 1.00x | 64.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 488.718 | 481.187–502.539 | 1.01x | 1271.000 | 1.61x | 205.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2029.685 | 1975.714–2193.833 | 1.00x | 746.000 | 1.00x | 210.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 6281.937 | 6225.021–6748.112 | 3.10x | 1002.000 | 1.34x | 298.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 2475.989 | 2290.219–2577.983 | 1.00x | 415.000 | 1.00x | 121.000 | 217 | 52 |
| toast-stream-4 | 8 | facet | 7804.467 | 7185.592–9298.604 | 3.15x | 356.000 | 0.86x | 148.000 | 295 | 68 |
| tabs-5-5-switches | 5 | plain | 641.679 | 602.009–673.047 | 1.00x | 596.000 | 1.00x | 171.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1524.683 | 1444.993–1636.081 | 2.38x | 1403.000 | 2.35x | 300.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 19414.137 | 19044.889–28042.516 | 1.00x | 1985.000 | 1.00x | 148.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 37691.577 | 36928.685–39297.743 | 1.94x | 1626.000 | 0.82x | 384.000 | 1824 | 313 |
| navigation-5-6-cycles | 60 | plain | 15009.364 | 14798.405–35307.382 | 1.00x | 488.000 | 1.00x | 164.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 35234.903 | 34409.817–36256.436 | 2.35x | 582.000 | 1.19x | 256.000 | 2229 | 375 |
| leaderboard-100 | 6 | plain | 3315.214 | 3176.876–3656.489 | 1.00x | 8916.000 | 1.00x | 160.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 7524.022 | 7206.783–7733.007 | 2.27x | 19216.000 | 2.16x | 257.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 53.020 | 47.071–62.945 | 1.00x | 2357.000 | 1.00x | 105.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 211.259 | 200.953–231.589 | 3.98x | 5072.000 | 2.15x | 230.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 334517.894 | 303705.306–364176.194 | 1.00x | 6133.000 | 1.00x | 151.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 788828.569 | 760477.978–825187.621 | 2.36x | 8016.000 | 1.31x | 673.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2374.416 | 2265.161–2679.327 | 1.00x | 732.000 | 1.00x | 163.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 9331.532 | 8774.170–9820.190 | 3.93x | 1157.000 | 1.58x | 314.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 8413.175 | 8212.391–9232.762 | 1.00x | 1081.000 | 1.00x | 152.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 14630.524 | 14330.231–14886.190 | 1.74x | 1670.000 | 1.54x | 212.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 5174.534 | 4723.804–5460.226 | 1.00x | 1135.000 | 1.00x | 112.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 7094.193 | 6941.212–7308.357 | 1.37x | 1629.000 | 1.44x | 232.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 72.048 | 65.188–79.991 | 1.00x | 585.000 | 1.00x | 76.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 80.431 | 76.606–441.075 | 1.12x | 1084.000 | 1.85x | 187.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 222.556 | 206.832–238.249 | 1.00x | 451.000 | 1.00x | 132.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 503.771 | 434.647–521.037 | 2.26x | 705.000 | 1.56x | 214.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 333.975 | 301.586–346.784 | 1.00x | 321.000 | 1.00x | 97.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1307.455 | 1255.207–1528.420 | 3.91x | 511.000 | 1.59x | 196.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 52573.908 | 51183.197–53579.464 | 1.00x | 4299.000 | 1.00x | 3219.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 72409.632 | 71123.951–81007.927 | 1.38x | 5404.000 | 1.26x | 3972.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2748.640 | 2581.927–3057.706 | 1.00x | 4962.000 | 1.00x | 176.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 21435.769 | 20900.811–66048.496 | 7.80x | 8601.000 | 1.73x | 207.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 9757.847 | 9619.729–10389.442 | 1.00x | 448.000 | 1.00x | 239.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 35271.010 | 34465.084–38305.344 | 3.61x | 1316.000 | 2.94x | 250.000 | 897 | 169 |
| button-native-scale-50 | 6 | plain | 601.357 | 579.244–651.232 | 1.00x | 1647.000 | 1.00x | 136.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 602.570 | 579.184–680.396 | 1.00x | 2387.000 | 1.45x | 179.000 | 0 | 0 |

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
