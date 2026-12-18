# UI components comparison

Harness revision: `601e37f10e1a58d9403b65276af69b4921545c33`. Facet: `c16ccdb28d86420a44638918eaee491d22cdbf0c`.

Measured on 2026-12-18 (UTC) on `ubuntu-latest` in [Library comparison run 50248930341](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/50248930341).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1943.248 | 1931.560–1984.344 | 1.00x | 391.000 | 1.00x | 140.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2811.779 | 2778.111–2901.460 | 1.45x | 440.000 | 1.13x | 151.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1363.401 | 1352.309–1433.899 | 1.00x | 372.000 | 1.00x | 131.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2765.755 | 2721.425–2811.628 | 2.03x | 408.000 | 1.10x | 139.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 27613.491 | 27272.277–32428.850 | 1.00x | 2092.000 | 1.00x | 199.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 63325.541 | 60972.425–69627.502 | 2.29x | 3008.000 | 1.44x | 290.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 411.410 | 382.228–431.249 | 1.00x | 12112.000 | 1.00x | 119.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1252.622 | 1224.967–1276.653 | 3.04x | 24607.000 | 2.03x | 244.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2816.366 | 2737.556–2860.515 | 1.00x | 2476.000 | 1.00x | 136.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 5558.931 | 5542.452–5588.980 | 1.97x | 4519.000 | 1.83x | 229.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3604.799 | 3421.120–4339.132 | 1.00x | 611.000 | 1.00x | 91.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 7974.575 | 7849.996–8110.484 | 2.21x | 1351.000 | 2.21x | 144.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 14963.634 | 14585.457–15717.993 | 1.00x | 1211.000 | 1.00x | 110.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 44841.948 | 44442.104–48065.668 | 3.00x | 2038.000 | 1.68x | 203.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 27952.524 | 27621.343–28538.070 | 1.00x | 4704.000 | 1.00x | 124.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 88685.021 | 87887.856–90000.764 | 3.17x | 8144.000 | 1.73x | 165.000 | 4242 | 1093 |
| mixed-scroll-300 | 50 | plain | 299.640 | 280.944–427.262 | 1.00x | 6950.000 | 1.00x | 132.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 385.153 | 376.865–399.549 | 1.29x | 13679.000 | 1.97x | 267.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1445.477 | 1402.230–2110.711 | 1.00x | 1888.000 | 1.00x | 176.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1453.679 | 1426.563–1470.045 | 1.01x | 2261.000 | 1.20x | 324.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1063.715 | 1057.306–1098.409 | 1.00x | 340.000 | 1.00x | 100.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1933.159 | 1920.499–1979.572 | 1.82x | 350.000 | 1.03x | 100.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 670.837 | 656.110–682.957 | 1.00x | 790.000 | 1.00x | 120.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 688.572 | 669.387–712.088 | 1.03x | 1255.000 | 1.59x | 181.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2973.402 | 2945.682–5098.159 | 1.00x | 738.000 | 1.00x | 201.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 9356.224 | 9281.994–11882.237 | 3.15x | 1002.000 | 1.36x | 290.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3137.816 | 2963.733–3355.841 | 1.00x | 444.000 | 1.00x | 157.000 | 208 | 52 |
| toast-stream-4 | 8 | facet | 9405.408 | 9196.753–9525.341 | 3.00x | 366.000 | 0.82x | 170.000 | 295 | 68 |
| tabs-5-5-switches | 5 | plain | 800.397 | 774.325–814.818 | 1.00x | 587.000 | 1.00x | 171.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1890.626 | 1858.742–1914.984 | 2.36x | 1396.000 | 2.38x | 294.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 27524.852 | 27188.264–28290.442 | 1.00x | 1994.000 | 1.00x | 188.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 53215.709 | 52205.212–55040.343 | 1.93x | 1617.000 | 0.81x | 368.000 | 1824 | 313 |
| navigation-5-6-cycles | 60 | plain | 20895.684 | 20583.939–22124.704 | 1.00x | 481.000 | 1.00x | 174.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 47091.966 | 46396.030–47612.815 | 2.25x | 614.000 | 1.28x | 295.000 | 2229 | 375 |
| leaderboard-100 | 6 | plain | 4211.349 | 4164.600–4391.049 | 1.00x | 8884.000 | 1.00x | 111.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 10435.312 | 10217.661–10966.263 | 2.48x | 19185.000 | 2.16x | 273.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 64.366 | 61.431–67.245 | 1.00x | 2357.000 | 1.00x | 87.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 242.424 | 236.079–256.015 | 3.77x | 5088.000 | 2.16x | 230.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 461072.166 | 457133.312–470699.217 | 1.00x | 6085.000 | 1.00x | 111.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1054636.904 | 1045493.460–1068527.469 | 2.29x | 8448.000 | 1.39x | 1236.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2922.577 | 2900.101–3142.091 | 1.00x | 692.000 | 1.00x | 180.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 11907.460 | 11486.777–12878.052 | 4.07x | 1157.000 | 1.67x | 307.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 12297.859 | 12041.609–12903.833 | 1.00x | 1081.000 | 1.00x | 149.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 20961.525 | 20779.614–21630.678 | 1.70x | 1676.000 | 1.55x | 207.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 7379.198 | 7102.471–8233.370 | 1.00x | 1167.000 | 1.00x | 128.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 11095.475 | 10900.414–11197.340 | 1.50x | 1614.000 | 1.38x | 190.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 87.604 | 83.382–89.965 | 1.00x | 625.000 | 1.00x | 107.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 91.517 | 87.988–96.622 | 1.04x | 1075.000 | 1.72x | 156.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 301.094 | 287.216–314.881 | 1.00x | 467.000 | 1.00x | 148.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 670.188 | 641.030–702.880 | 2.23x | 719.000 | 1.54x | 209.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 408.649 | 397.640–423.098 | 1.00x | 345.000 | 1.00x | 115.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1729.781 | 1695.004–1784.506 | 4.23x | 510.000 | 1.48x | 179.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 73495.373 | 72955.156–74748.716 | 1.00x | 4291.000 | 1.00x | 3212.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 100213.258 | 99262.707–103861.905 | 1.36x | 5396.000 | 1.26x | 3995.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3458.969 | 3352.397–4126.775 | 1.00x | 4938.000 | 1.00x | 142.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 30276.642 | 29287.696–30684.102 | 8.75x | 8561.000 | 1.73x | 223.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 12911.228 | 12728.799–16015.589 | 1.00x | 432.000 | 1.00x | 208.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 43749.504 | 42268.418–44714.663 | 3.39x | 1306.000 | 3.02x | 252.000 | 897 | 169 |
| button-native-scale-50 | 6 | plain | 715.205 | 694.531–794.602 | 1.00x | 1639.000 | 1.00x | 129.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 726.355 | 714.224–754.050 | 1.02x | 2396.000 | 1.46x | 169.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.20x | 1.54x |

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
