# UI components comparison

Harness revision: `6ac81e5730432580ae1204306e8d9cf007afa0ac`. Facet: `dd4309df7aed142f5dc7c90332c365e0512c585c`.

Measured on 2026-12-15 (UTC) on `ubuntu-latest` in [Library comparison run 49570517438](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/49570517438).

Floor check: in `button-native-scale-50` every Facet sample was faster than every plain sample (0.91x plain), so the plain lane is not yet the floor for that workload.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 1633.140 | 1607.571–1689.894 | 1.00x | 364.000 | 1.00x | 131.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 12159.348 | 11988.804–12948.382 | 7.45x | 2103.000 | 5.78x | 181.000 | 1575 | 516 |
| hud-60-frames | 60 | plain | 1257.270 | 1231.281–1337.279 | 1.00x | 327.000 | 1.00x | 99.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 1984.802 | 1954.233–2028.327 | 1.58x | 2102.000 | 6.43x | 226.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 27032.829 | 26587.757–31266.153 | 1.00x | 2017.000 | 1.00x | 219.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 57026.670 | 53615.668–63571.664 | 2.11x | 4544.000 | 2.25x | 292.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 381.497 | 367.596–395.088 | 1.00x | 11439.000 | 1.00x | 111.000 | 0 | 0 |
| inventory-500 | 40 | facet | 878.637 | 828.242–892.457 | 2.30x | 25015.000 | 2.19x | 260.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3076.043 | 3031.988–3129.583 | 1.00x | 2389.000 | 1.00x | 151.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 7665.198 | 7595.895–7942.640 | 2.49x | 5921.000 | 2.48x | 179.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 3307.779 | 3255.171–3379.265 | 1.00x | 582.000 | 1.00x | 100.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 6302.923 | 6225.948–6393.037 | 1.91x | 2987.000 | 5.13x | 184.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 12343.320 | 12253.856–12714.461 | 1.00x | 1185.000 | 1.00x | 126.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 36584.927 | 36070.622–47318.823 | 2.96x | 3768.000 | 3.18x | 106.000 | 2250 | 250 |
| card-collection-60 | 1 | plain | 22848.733 | 22617.009–23563.567 | 1.00x | 4462.000 | 1.00x | 85.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 65916.801 | 65465.160–67763.047 | 2.88x | 9288.000 | 2.08x | 156.000 | 4209 | 1082 |
| mixed-scroll-300 | 50 | plain | 268.900 | 261.228–277.733 | 1.00x | 6657.000 | 1.00x | 164.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 339.615 | 336.480–359.375 | 1.26x | 14613.000 | 2.20x | 224.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1230.700 | 1188.547–1264.240 | 1.00x | 1803.000 | 1.00x | 144.000 | 74 | 4 |
| settings-17-values | 17 | facet | 2444.695 | 2395.111–2622.349 | 1.99x | 3604.000 | 2.00x | 280.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1069.681 | 1061.489–1082.030 | 1.00x | 302.000 | 1.00x | 100.000 | 225 | 0 |
| text-input-200 | 200 | facet | 1636.614 | 1619.369–1659.277 | 1.53x | 2031.000 | 6.73x | 130.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 555.697 | 553.714–576.398 | 1.00x | 735.000 | 1.00x | 106.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 548.806 | 535.136–564.199 | 0.99x | 2833.000 | 3.85x | 202.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 2393.179 | 2369.724–2874.584 | 1.00x | 684.000 | 1.00x | 186.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 8258.689 | 8125.423–8641.769 | 3.45x | 2525.000 | 3.69x | 357.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 2613.716 | 2550.201–2704.141 | 1.00x | 387.000 | 1.00x | 136.000 | 202 | 52 |
| toast-stream-4 | 8 | facet | 6528.637 | 6458.743–6617.359 | 2.50x | 2052.000 | 5.30x | 247.000 | 269 | 59 |
| tabs-5-5-switches | 5 | plain | 712.780 | 697.548–724.797 | 1.00x | 560.000 | 1.00x | 170.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 2527.969 | 2431.925–2614.948 | 3.55x | 2909.000 | 5.19x | 258.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 22030.173 | 21741.690–24948.591 | 1.00x | 1937.000 | 1.00x | 170.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 39010.165 | 38416.372–40796.202 | 1.77x | 3224.000 | 1.66x | 323.000 | 1770 | 295 |
| navigation-5-6-cycles | 60 | plain | 17164.562 | 16945.606–17441.763 | 1.00x | 466.000 | 1.00x | 172.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 33887.287 | 33463.597–37052.488 | 1.97x | 2297.000 | 4.93x | 269.000 | 2184 | 360 |
| leaderboard-100 | 6 | plain | 3723.100 | 3643.242–4008.093 | 1.00x | 8327.000 | 1.00x | 112.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 8451.724 | 8210.786–8656.709 | 2.27x | 19704.000 | 2.37x | 271.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 51.246 | 47.391–65.708 | 1.00x | 2257.000 | 1.00x | 97.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 414.988 | 393.776–457.411 | 8.10x | 6498.000 | 2.88x | 276.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 383784.043 | 347095.665–413625.458 | 1.00x | 5949.000 | 1.00x | 183.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 781678.469 | 770467.447–794702.664 | 2.04x | 8657.000 | 1.46x | 690.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 2480.028 | 2451.075–2512.536 | 1.00x | 689.000 | 1.00x | 218.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 11533.210 | 11341.836–12315.774 | 4.65x | 2730.000 | 3.96x | 297.000 | 533 | 48 |
| input-type-switch-20 | 20 | plain | 9374.528 | 9305.565–9723.606 | 1.00x | 1064.000 | 1.00x | 140.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 14285.620 | 14198.590–14911.880 | 1.52x | 3299.000 | 3.10x | 177.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 6637.058 | 6475.488–6913.900 | 1.00x | 1114.000 | 1.00x | 71.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 8635.510 | 8501.811–8920.924 | 1.30x | 3137.000 | 2.82x | 159.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 66.719 | 63.304–78.036 | 1.00x | 560.000 | 1.00x | 60.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 1972.543 | 1935.548–1997.240 | 29.56x | 2697.000 | 4.82x | 161.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 265.014 | 259.156–293.306 | 1.00x | 450.000 | 1.00x | 154.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 478.532 | 462.177–601.935 | 1.81x | 2311.000 | 5.14x | 220.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 328.719 | 321.748–338.483 | 1.00x | 332.000 | 1.00x | 121.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1318.759 | 1314.693–1364.847 | 4.01x | 2055.000 | 6.19x | 132.000 | 60 | 0 |
| gamepad-grid-6x6 | 35 | plain | 52880.455 | 52500.320–53113.442 | 1.00x | 4300.000 | 1.00x | 3206.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 72167.094 | 71730.135–72463.284 | 1.36x | 12027.000 | 2.80x | 3918.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3051.707 | 2994.592–3108.492 | 1.00x | 4820.000 | 1.00x | 125.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 20431.407 | 20238.400–20983.368 | 6.70x | 9616.000 | 2.00x | 263.000 | 1023 | 138 |
| modal-on-modal | 12 | plain | 10251.874 | 10107.369–10376.319 | 1.00x | 389.000 | 1.00x | 207.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 30472.641 | 29899.148–31163.278 | 2.97x | 2988.000 | 7.68x | 246.000 | 784 | 137 |
| button-native-scale-50 | 6 | plain | 572.661 | 551.741–590.258 | 1.00x | 1529.000 | 1.00x | 138.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 522.487 | 505.692–542.106 | 0.91x | 4052.000 | 2.65x | 185.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.56x | 3.40x |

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
