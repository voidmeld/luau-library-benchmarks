# UI components comparison

Harness revision: `dbe6d847c89ce9cec078a2d7856ceab3445d790d`. Facet: `73b395605a4a6a393caeb706c502bff5985d57c5`.

Measured on 2026-12-16 (UTC) on `ubuntu-latest` in [Library comparison run 49749635934](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/49749635934).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1658.856 | 1627.690–1678.064 | 1.00x | 364.000 | 1.00x | 124.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2231.283 | 2174.241–2300.015 | 1.35x | 426.000 | 1.17x | 159.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1188.529 | 1135.388–1231.193 | 1.00x | 358.000 | 1.00x | 121.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2192.439 | 2161.669–2249.888 | 1.84x | 395.000 | 1.10x | 139.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 24535.363 | 23769.614–28769.492 | 1.00x | 2025.000 | 1.00x | 214.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 52181.411 | 49593.136–55592.000 | 2.13x | 2933.000 | 1.45x | 305.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 238.816 | 232.693–254.373 | 1.00x | 11455.000 | 1.00x | 135.000 | 0 | 0 |
| inventory-500 | 40 | facet | 794.621 | 767.501–840.457 | 3.33x | 23791.000 | 2.08x | 242.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 2529.345 | 2494.190–2561.882 | 1.00x | 2396.000 | 1.00x | 143.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 4685.622 | 4641.726–4737.667 | 1.85x | 4422.000 | 1.85x | 228.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3288.523 | 3063.619–3695.479 | 1.00x | 590.000 | 1.00x | 116.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 6575.401 | 6438.985–6645.291 | 2.00x | 1311.000 | 2.22x | 154.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 14121.960 | 13554.886–14614.394 | 1.00x | 1184.000 | 1.00x | 109.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 39355.204 | 38933.715–39977.257 | 2.79x | 2010.000 | 1.70x | 219.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 25190.057 | 24637.646–25748.703 | 1.00x | 4454.000 | 1.00x | 141.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 74965.283 | 73973.472–75252.776 | 2.98x | 7895.000 | 1.77x | 155.000 | 4242 | 1093 |
| mixed-scroll-300 | 50 | plain | 252.873 | 243.492–391.094 | 1.00x | 6657.000 | 1.00x | 132.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 349.001 | 333.356–367.728 | 1.38x | 13131.000 | 1.97x | 258.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1029.977 | 996.582–1107.092 | 1.00x | 1803.000 | 1.00x | 176.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1019.748 | 993.665–1048.531 | 0.99x | 2176.000 | 1.21x | 323.000 | 29 | 0 |
| text-input-200 | 200 | plain | 964.080 | 956.086–1279.112 | 1.00x | 324.000 | 1.00x | 102.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1581.901 | 1557.713–1594.655 | 1.64x | 344.000 | 1.06x | 112.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 505.379 | 480.430–519.638 | 1.00x | 751.000 | 1.00x | 120.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 501.889 | 485.712–512.356 | 0.99x | 1230.000 | 1.64x | 188.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2215.433 | 2189.664–2256.885 | 1.00x | 716.000 | 1.00x | 217.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 7589.437 | 7544.672–7636.939 | 3.43x | 958.000 | 1.34x | 288.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 2695.863 | 2599.323–2964.244 | 1.00x | 422.000 | 1.00x | 156.000 | 211 | 52 |
| toast-stream-4 | 8 | facet | 7952.874 | 7880.457–8174.178 | 2.95x | 348.000 | 0.82x | 161.000 | 295 | 68 |
| tabs-5-5-switches | 5 | plain | 639.231 | 614.836–668.081 | 1.00x | 561.000 | 1.00x | 172.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 1481.560 | 1452.711–1502.164 | 2.32x | 1366.000 | 2.43x | 300.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 23231.729 | 22889.715–23980.745 | 1.00x | 1945.000 | 1.00x | 178.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 44745.214 | 43821.231–47321.438 | 1.93x | 1597.000 | 0.82x | 365.000 | 1824 | 313 |
| navigation-5-6-cycles | 60 | plain | 18366.014 | 18257.321–21738.484 | 1.00x | 466.000 | 1.00x | 180.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 41389.935 | 40963.075–42054.048 | 2.25x | 595.000 | 1.28x | 301.000 | 2229 | 375 |
| leaderboard-100 | 6 | plain | 3521.446 | 3462.378–3564.001 | 1.00x | 8318.000 | 1.00x | 120.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 7702.343 | 7649.530–8014.455 | 2.19x | 18464.000 | 2.22x | 272.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 38.449 | 36.211–40.659 | 1.00x | 2288.000 | 1.00x | 103.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 164.377 | 161.907–194.678 | 4.28x | 4926.000 | 2.15x | 237.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 453700.767 | 414640.173–488540.319 | 1.00x | 5892.000 | 1.00x | 135.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 923775.302 | 920277.142–943404.046 | 2.04x | 7309.000 | 1.24x | 715.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2448.622 | 2431.321–2590.971 | 1.00x | 681.000 | 1.00x | 202.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 9469.770 | 9391.906–10188.560 | 3.87x | 1132.000 | 1.66x | 315.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 10253.209 | 10005.235–11006.368 | 1.00x | 1051.000 | 1.00x | 136.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 17347.966 | 17014.428–18044.140 | 1.69x | 1643.000 | 1.56x | 204.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 6396.877 | 6200.033–6909.952 | 1.00x | 1105.000 | 1.00x | 119.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 8410.502 | 8345.296–8671.840 | 1.31x | 1559.000 | 1.41x | 199.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 54.584 | 52.966–68.633 | 1.00x | 592.000 | 1.00x | 116.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 63.563 | 61.627–73.926 | 1.16x | 1047.000 | 1.77x | 169.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 222.351 | 215.617–244.577 | 1.00x | 450.000 | 1.00x | 154.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 487.474 | 455.996–494.161 | 2.19x | 693.000 | 1.54x | 212.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 296.646 | 282.491–316.231 | 1.00x | 332.000 | 1.00x | 121.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1292.262 | 1288.465–1351.210 | 4.36x | 507.000 | 1.53x | 190.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 52803.518 | 51971.597–53986.245 | 1.00x | 4253.000 | 1.00x | 3198.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 73633.895 | 73301.117–75287.562 | 1.39x | 5931.000 | 1.39x | 4542.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3095.412 | 3013.925–3133.721 | 1.00x | 4699.000 | 1.00x | 173.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 23624.225 | 23118.989–24057.832 | 7.63x | 8259.000 | 1.76x | 222.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 11233.756 | 11046.073–11617.585 | 1.00x | 418.000 | 1.00x | 214.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 33636.382 | 32933.345–34390.808 | 2.99x | 1132.000 | 2.71x | 251.000 | 828 | 152 |
| button-native-scale-50 | 6 | plain | 437.684 | 418.171–449.503 | 1.00x | 1529.000 | 1.00x | 136.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 437.124 | 407.314–463.854 | 1.00x | 2275.000 | 1.49x | 171.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.13x | 1.55x |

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
