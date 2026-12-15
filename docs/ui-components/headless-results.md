# UI components comparison

Harness revision: `f8c4ec0c586e499eb094a17470ee38970455b56d`. Facet: `e685e5b2d7da80192899fdffd6603002cf31c1a7`.

Measured on 2026-12-15 (UTC) on `ubuntu-latest` in [Library comparison run 49650555028](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/49650555028).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 2138.104 | 2118.238–2179.281 | 1.00x | 348.000 | 1.00x | 108.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 17004.973 | 16823.316–18096.993 | 7.95x | 2095.000 | 6.02x | 222.000 | 1575 | 516 |
| hud-60-frames | 60 | plain | 1542.138 | 1525.447–1571.131 | 1.00x | 295.000 | 1.00x | 59.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2997.154 | 2925.070–3013.052 | 1.94x | 2102.000 | 7.13x | 226.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 32967.386 | 31451.560–38224.447 | 1.00x | 2017.000 | 1.00x | 227.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 68147.045 | 65076.879–76985.591 | 2.07x | 4532.000 | 2.25x | 292.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 386.018 | 368.896–424.420 | 1.00x | 11446.000 | 1.00x | 121.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1123.689 | 1050.192–1147.083 | 2.91x | 25015.000 | 2.19x | 250.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3564.024 | 3523.820–3733.279 | 1.00x | 2381.000 | 1.00x | 144.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 9354.718 | 9240.936–9432.633 | 2.62x | 5961.000 | 2.50x | 194.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 4494.925 | 4384.659–5146.977 | 1.00x | 582.000 | 1.00x | 68.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 9180.673 | 9014.766–9508.514 | 2.04x | 2956.000 | 5.08x | 183.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 19173.552 | 18868.253–19715.057 | 1.00x | 1185.000 | 1.00x | 117.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 50299.154 | 49824.812–50539.040 | 2.62x | 3760.000 | 3.17x | 121.000 | 2250 | 250 |
| card-collection-60 | 1 | plain | 33649.944 | 33207.215–34113.766 | 1.00x | 4430.000 | 1.00x | 92.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 86467.115 | 85715.889–87707.771 | 2.57x | 9271.000 | 2.09x | 174.000 | 4209 | 1082 |
| mixed-scroll-300 | 50 | plain | 304.986 | 300.969–316.458 | 1.00x | 6625.000 | 1.00x | 133.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 395.333 | 383.842–405.372 | 1.30x | 14604.000 | 2.20x | 263.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1447.319 | 1436.989–1502.662 | 1.00x | 1770.000 | 1.00x | 160.000 | 74 | 4 |
| settings-17-values | 17 | facet | 3190.187 | 3120.197–4195.845 | 2.20x | 3644.000 | 2.06x | 320.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1221.518 | 1211.491–1271.932 | 1.00x | 300.000 | 1.00x | 61.000 | 225 | 0 |
| text-input-200 | 200 | facet | 2115.243 | 2075.214–2175.364 | 1.73x | 2030.000 | 6.77x | 167.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 709.287 | 691.303–733.742 | 1.00x | 750.000 | 1.00x | 111.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 715.288 | 688.628–726.568 | 1.01x | 2793.000 | 3.72x | 164.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 3190.306 | 3098.441–3311.612 | 1.00x | 692.000 | 1.00x | 193.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 12745.214 | 12584.245–12872.151 | 3.99x | 2525.000 | 3.65x | 349.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3730.214 | 3629.437–3877.176 | 1.00x | 385.000 | 1.00x | 124.000 | 211 | 52 |
| toast-stream-4 | 8 | facet | 9036.880 | 8691.448–11176.113 | 2.42x | 2027.000 | 5.26x | 215.000 | 269 | 59 |
| tabs-5-5-switches | 5 | plain | 906.245 | 881.359–943.685 | 1.00x | 520.000 | 1.00x | 122.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 3367.942 | 3086.350–3513.493 | 3.72x | 2893.000 | 5.56x | 266.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 29836.439 | 29466.542–30890.907 | 1.00x | 1945.000 | 1.00x | 186.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 51187.896 | 50601.105–51860.996 | 1.72x | 3184.000 | 1.64x | 337.000 | 1770 | 295 |
| navigation-5-6-cycles | 60 | plain | 24388.084 | 24252.321–24840.871 | 1.00x | 473.000 | 1.00x | 182.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 45419.622 | 45217.185–46074.508 | 1.86x | 2281.000 | 4.82x | 260.000 | 2184 | 360 |
| leaderboard-100 | 6 | plain | 4566.275 | 4396.499–4840.484 | 1.00x | 8302.000 | 1.00x | 129.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 10159.637 | 9978.000–10382.261 | 2.22x | 19689.000 | 2.37x | 272.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 52.998 | 51.526–74.188 | 1.00x | 2272.000 | 1.00x | 87.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 463.882 | 439.736–491.984 | 8.75x | 6458.000 | 2.84x | 220.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 548618.957 | 522562.172–575110.820 | 1.00x | 5908.000 | 1.00x | 119.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1067357.639 | 1059583.495–1103438.373 | 1.95x | 8657.000 | 1.47x | 680.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 3318.843 | 3247.280–3408.679 | 1.00x | 690.000 | 1.00x | 219.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 15327.831 | 15009.158–16056.614 | 4.62x | 2696.000 | 3.91x | 272.000 | 533 | 48 |
| input-type-switch-20 | 20 | plain | 14519.840 | 14365.955–14736.321 | 1.00x | 1048.000 | 1.00x | 125.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 20926.282 | 20690.935–21308.661 | 1.44x | 3298.000 | 3.15x | 195.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 8490.063 | 8335.605–9527.770 | 1.00x | 1114.000 | 1.00x | 136.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 12061.356 | 11742.304–12802.754 | 1.42x | 3145.000 | 2.82x | 149.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 72.535 | 68.678–75.210 | 1.00x | 561.000 | 1.00x | 68.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 2397.274 | 2334.397–2511.988 | 33.05x | 2705.000 | 4.82x | 169.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 301.280 | 293.746–324.443 | 1.00x | 417.000 | 1.00x | 108.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 631.003 | 612.308–822.288 | 2.09x | 2295.000 | 5.50x | 266.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 399.952 | 388.492–416.794 | 1.00x | 332.000 | 1.00x | 113.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1768.606 | 1704.577–2107.927 | 4.42x | 2079.000 | 6.26x | 140.000 | 60 | 0 |
| gamepad-grid-6x6 | 35 | plain | 61171.961 | 60668.496–61765.724 | 1.00x | 4260.000 | 1.00x | 3205.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 83431.309 | 82787.824–89222.050 | 1.36x | 12563.000 | 2.95x | 4433.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3947.664 | 3893.813–4034.706 | 1.00x | 4675.000 | 1.00x | 117.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 26725.058 | 26350.973–27138.867 | 6.77x | 9648.000 | 2.06x | 253.000 | 1023 | 138 |
| modal-on-modal | 12 | plain | 14144.289 | 14089.467–14726.872 | 1.00x | 389.000 | 1.00x | 207.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 38581.223 | 38080.222–39169.426 | 2.73x | 3055.000 | 7.85x | 256.000 | 784 | 137 |
| button-native-scale-50 | 6 | plain | 637.956 | 612.819–666.137 | 1.00x | 1498.000 | 1.00x | 113.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 603.221 | 593.312–625.091 | 0.95x | 4113.000 | 2.75x | 186.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.65x | 3.44x |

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
