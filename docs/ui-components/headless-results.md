# UI components comparison

Harness revision: `081acc1ed327f0ace503c6a08fb26987392bfb21`. Facet: `35de254f639d5885cf13363c2cc771d9d882e76c`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1560.551 | 1544.988–1597.376 | 1.00x | 326.000 | 1.00x | 124.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2707.440 | 2683.494–2763.633 | 1.73x | 403.000 | 1.24x | 158.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1177.207 | 1168.224–1233.140 | 1.00x | 323.000 | 1.00x | 122.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2069.561 | 2045.816–2107.838 | 1.76x | 383.000 | 1.19x | 143.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 26046.725 | 25749.143–30430.090 | 1.00x | 1462.000 | 1.00x | 205.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 64716.573 | 63586.926–69217.222 | 2.48x | 2472.000 | 1.69x | 231.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 404.661 | 383.329–454.915 | 1.00x | 6306.000 | 1.00x | 152.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1011.801 | 977.751–1037.009 | 2.50x | 17447.000 | 2.77x | 264.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2831.321 | 2796.209–2862.958 | 1.00x | 1537.000 | 1.00x | 146.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 5480.743 | 5334.766–6621.495 | 1.94x | 3698.000 | 2.41x | 232.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 2935.186 | 2898.512–2992.942 | 1.00x | 483.000 | 1.00x | 94.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 6458.577 | 6343.737–6660.696 | 2.20x | 1198.000 | 2.48x | 163.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 9478.168 | 9435.894–9577.448 | 1.00x | 643.000 | 1.00x | 111.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 35281.434 | 35037.245–35584.332 | 3.72x | 1666.000 | 2.59x | 153.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 21283.157 | 20945.438–22673.881 | 1.00x | 3116.000 | 1.00x | 165.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 72582.314 | 70971.107–80166.207 | 3.41x | 6891.000 | 2.21x | 194.000 | 4244 | 1093 |
| mixed-scroll-300 | 50 | plain | 265.884 | 258.393–278.442 | 1.00x | 4273.000 | 1.00x | 173.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 367.764 | 356.398–390.959 | 1.38x | 10569.000 | 2.47x | 267.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1349.259 | 1312.106–1516.395 | 1.00x | 1349.000 | 1.00x | 172.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1305.252 | 1271.204–1422.013 | 0.97x | 1960.000 | 1.45x | 263.000 | 37 | 0 |
| text-input-200 | 200 | plain | 815.252 | 794.653–877.439 | 1.00x | 301.000 | 1.00x | 118.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1316.191 | 1280.177–1412.837 | 1.61x | 333.000 | 1.11x | 111.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 704.554 | 676.374–739.513 | 1.00x | 555.000 | 1.00x | 89.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 714.399 | 694.294–750.863 | 1.01x | 1053.000 | 1.90x | 144.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 1942.544 | 1916.596–2026.131 | 1.00x | 634.000 | 1.00x | 204.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 6058.893 | 5979.994–7704.078 | 3.12x | 910.000 | 1.44x | 298.000 | 305 | 0 |
| toast-stream-4 | 8 | plain | 2604.926 | 2570.614–2678.187 | 1.00x | 344.000 | 1.00x | 158.000 | 220 | 52 |
| toast-stream-4 | 8 | facet | 7423.050 | 7278.016–10179.198 | 2.85x | 343.000 | 1.00x | 175.000 | 283 | 68 |
| tabs-5-5-switches | 5 | plain | 723.462 | 698.876–780.726 | 1.00x | 486.000 | 1.00x | 167.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1735.411 | 1701.100–1764.443 | 2.40x | 1248.000 | 2.57x | 241.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 22179.751 | 22029.725–22590.339 | 1.00x | 1574.000 | 1.00x | 176.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 46540.834 | 46074.032–47661.902 | 2.10x | 1405.000 | 0.89x | 318.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 21837.501 | 21034.888–22624.275 | 1.00x | 351.000 | 1.00x | 155.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 50964.902 | 50298.345–52027.600 | 2.33x | 502.000 | 1.43x | 239.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 2699.531 | 2602.234–2772.090 | 1.00x | 4936.000 | 1.00x | 154.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 6322.246 | 6078.968–6899.680 | 2.34x | 14695.000 | 2.98x | 301.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 39.829 | 37.846–46.749 | 1.00x | 1444.000 | 1.00x | 105.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 221.178 | 216.601–252.864 | 5.55x | 3951.000 | 2.74x | 232.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 320130.325 | 317226.263–332024.800 | 1.00x | 2184.000 | 1.00x | 120.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 914268.510 | 902711.248–937157.542 | 2.86x | 5520.000 | 2.53x | 218.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 2806.922 | 2719.084–2875.548 | 1.00x | 595.000 | 1.00x | 190.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 12541.180 | 12272.742–12980.675 | 4.47x | 1046.000 | 1.76x | 274.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 9372.733 | 9316.109–9722.741 | 1.00x | 727.000 | 1.00x | 142.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 16006.929 | 15759.692–16285.711 | 1.71x | 1440.000 | 1.98x | 163.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 6591.792 | 6491.832–8367.795 | 1.00x | 840.000 | 1.00x | 113.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 8859.293 | 8664.663–8992.726 | 1.34x | 1412.000 | 1.68x | 140.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 39.270 | 37.537–52.581 | 1.00x | 371.000 | 1.00x | 91.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 75.703 | 71.705–93.480 | 1.93x | 876.000 | 2.36x | 125.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 231.360 | 221.555–236.127 | 1.00x | 390.000 | 1.00x | 140.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 451.001 | 444.322–458.363 | 1.95x | 645.000 | 1.65x | 220.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 329.486 | 320.293–338.891 | 1.00x | 305.000 | 1.00x | 114.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1377.024 | 1352.037–1387.329 | 4.18x | 493.000 | 1.62x | 194.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 58793.575 | 58040.471–64341.053 | 1.00x | 3922.000 | 1.00x | 2865.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 82982.380 | 81747.241–87020.848 | 1.41x | 5102.000 | 1.30x | 3675.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 2725.424 | 2637.534–3718.879 | 1.00x | 3166.000 | 1.00x | 158.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 19285.970 | 18698.289–19879.321 | 7.08x | 6676.000 | 2.11x | 257.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 9295.545 | 9204.637–9465.452 | 1.00x | 400.000 | 1.00x | 226.000 | 1284 | 163 |
| modal-on-modal | 12 | facet | 29856.522 | 29574.256–31525.046 | 3.21x | 1212.000 | 3.03x | 257.000 | 899 | 169 |
| button-native-scale-50 | 6 | plain | 338.151 | 334.085–351.822 | 1.00x | 1047.000 | 1.00x | 138.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 320.475 | 302.528–350.620 | 0.95x | 1924.000 | 1.84x | 181.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.26x | 1.85x |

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
