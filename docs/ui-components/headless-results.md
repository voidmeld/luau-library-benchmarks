# UI components comparison

Harness revision: `3f9352f7d8ec6cfdd19b850d94f2063e8c6c17e8`. Facet: `5ea5e7734e8cd25ea712a29cb0ff65d6258ae890`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 2275.911 | 2186.865–2311.817 | 1.00x | 334.000 | 1.00x | 140.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 3497.657 | 3437.525–3614.435 | 1.54x | 396.000 | 1.19x | 161.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1225.999 | 1202.743–1360.824 | 1.00x | 306.000 | 1.00x | 103.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2482.795 | 2440.994–2557.919 | 2.03x | 370.000 | 1.21x | 112.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 26241.573 | 25601.645–31743.377 | 1.00x | 1462.000 | 1.00x | 213.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 60260.087 | 55404.140–64000.703 | 2.30x | 2448.000 | 1.67x | 236.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 471.759 | 442.755–539.144 | 1.00x | 6297.000 | 1.00x | 160.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1471.632 | 1407.523–1545.230 | 3.12x | 15795.000 | 2.51x | 270.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 1973.789 | 1920.780–2087.409 | 1.00x | 1545.000 | 1.00x | 161.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 3591.936 | 3570.093–3774.670 | 1.82x | 3587.000 | 2.32x | 233.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3797.727 | 3729.434–4028.205 | 1.00x | 490.000 | 1.00x | 101.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 8151.523 | 8033.275–8321.449 | 2.15x | 1137.000 | 2.32x | 154.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 11202.237 | 11111.904–11484.150 | 1.00x | 635.000 | 1.00x | 95.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 40722.167 | 40315.055–41709.634 | 3.64x | 1515.000 | 2.39x | 153.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 32282.888 | 31824.454–33064.355 | 1.00x | 2962.000 | 1.00x | 133.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 63991.464 | 62473.416–65577.300 | 1.98x | 5228.000 | 1.77x | 185.000 | 3764 | 853 |
| mixed-scroll-300 | 50 | plain | 394.265 | 374.678–419.331 | 1.00x | 4281.000 | 1.00x | 157.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 535.528 | 487.729–603.595 | 1.36x | 9066.000 | 2.12x | 268.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1401.883 | 1332.293–1481.512 | 1.00x | 1367.000 | 1.00x | 178.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1331.843 | 1287.490–1423.143 | 0.95x | 1952.000 | 1.43x | 263.000 | 37 | 0 |
| text-input-200 | 200 | plain | 1101.679 | 1077.883–1126.005 | 1.00x | 292.000 | 1.00x | 93.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1654.932 | 1610.036–1752.114 | 1.50x | 338.000 | 1.16x | 119.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 532.033 | 507.887–547.888 | 1.00x | 563.000 | 1.00x | 105.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 534.467 | 520.376–561.717 | 1.00x | 1018.000 | 1.81x | 145.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2559.040 | 2487.913–2599.557 | 1.00x | 624.000 | 1.00x | 204.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 7504.710 | 7370.254–7755.063 | 2.93x | 905.000 | 1.45x | 290.000 | 307 | 0 |
| toast-stream-4 | 8 | plain | 3718.506 | 3679.263–3900.465 | 1.00x | 334.000 | 1.00x | 150.000 | 220 | 52 |
| toast-stream-4 | 8 | facet | 10182.284 | 10015.093–10625.089 | 2.74x | 337.000 | 1.01x | 147.000 | 283 | 68 |
| tabs-5-5-switches | 5 | plain | 850.455 | 820.579–890.809 | 1.00x | 483.000 | 1.00x | 173.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1929.125 | 1863.212–1988.855 | 2.27x | 1230.000 | 2.55x | 253.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 19997.270 | 19825.554–20887.727 | 1.00x | 1572.000 | 1.00x | 174.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 36157.928 | 35165.316–49773.648 | 1.81x | 1373.000 | 0.87x | 320.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 21166.884 | 20858.920–21590.683 | 1.00x | 367.000 | 1.00x | 166.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 44671.743 | 44034.702–45758.011 | 2.11x | 470.000 | 1.28x | 218.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 2890.587 | 2811.599–2974.161 | 1.00x | 5191.000 | 1.00x | 154.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 6896.905 | 6628.565–7926.050 | 2.39x | 13807.000 | 2.66x | 293.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 48.210 | 45.545–61.805 | 1.00x | 1443.000 | 1.00x | 104.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 295.351 | 281.505–344.963 | 6.13x | 3775.000 | 2.62x | 237.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 471905.682 | 443893.296–546108.163 | 1.00x | 2192.000 | 1.00x | 128.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1326895.223 | 1297645.750–1406199.952 | 2.81x | 5046.000 | 2.30x | 210.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 2037.657 | 1979.529–2133.609 | 1.00x | 618.000 | 1.00x | 205.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 8413.866 | 8027.171–8714.282 | 4.13x | 1021.000 | 1.65x | 253.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 16170.119 | 15706.293–16393.956 | 1.00x | 727.000 | 1.00x | 134.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 21876.534 | 21472.461–22809.677 | 1.35x | 1354.000 | 1.86x | 153.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 7036.328 | 6934.098–7248.680 | 1.00x | 849.000 | 1.00x | 113.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 9152.648 | 9016.298–9231.464 | 1.30x | 1359.000 | 1.60x | 148.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 54.843 | 52.259–66.420 | 1.00x | 386.000 | 1.00x | 98.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 101.694 | 93.942–114.343 | 1.85x | 815.000 | 2.11x | 109.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 350.473 | 337.218–357.326 | 1.00x | 382.000 | 1.00x | 147.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 677.994 | 665.871–693.513 | 1.93x | 619.000 | 1.62x | 226.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 373.759 | 356.026–415.024 | 1.00x | 296.000 | 1.00x | 106.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1513.450 | 1450.377–1557.102 | 4.05x | 471.000 | 1.59x | 201.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 62467.169 | 61896.572–66142.205 | 1.00x | 3273.000 | 1.00x | 2263.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 90447.443 | 88715.394–92564.473 | 1.45x | 4314.000 | 1.32x | 3025.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3111.792 | 3035.781–3190.244 | 1.00x | 3172.000 | 1.00x | 149.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 22325.996 | 21897.206–22818.935 | 7.17x | 6439.000 | 2.03x | 263.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 11181.917 | 11044.265–11313.520 | 1.00x | 407.000 | 1.00x | 225.000 | 1284 | 163 |
| modal-on-modal | 12 | facet | 35833.091 | 35451.090–36278.635 | 3.20x | 1217.000 | 2.99x | 255.000 | 899 | 169 |
| button-native-scale-50 | 6 | plain | 533.073 | 522.664–546.769 | 1.00x | 1015.000 | 1.00x | 114.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 524.788 | 489.473–564.752 | 0.98x | 1812.000 | 1.79x | 205.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.17x | 1.76x |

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
