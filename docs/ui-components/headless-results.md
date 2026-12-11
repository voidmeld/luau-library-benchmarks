# UI components comparison

Harness revision: `377a0d4db4b03aab4b5e1241c3945d1b94d5aff6`. Facet: `a7b6a5259adf97cfe11fc0d47930e1a79416e5d0`.

Measured on 2026-12-11 (UTC) on `ubuntu-latest` in [Library comparison run 48888611006](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/48888611006).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 2196.038 | 2157.827–2285.214 | 1.00x | 356.000 | 1.00x | 115.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 16714.467 | 16504.458–17102.087 | 7.61x | 1969.000 | 5.53x | 149.000 | 1543 | 505 |
| hud-60-frames | 60 | plain | 1600.929 | 1521.451–1624.884 | 1.00x | 366.000 | 1.00x | 89.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 3068.009 | 3031.591–3599.116 | 1.92x | 2024.000 | 5.53x | 120.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 33669.205 | 32473.013–39065.627 | 1.00x | 1974.000 | 1.00x | 131.000 | 6203 | 0 |
| world-markers-50 | 100 | facet | 67128.659 | 65562.010–74605.347 | 1.99x | 4462.000 | 2.26x | 144.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 371.240 | 369.527–390.686 | 1.00x | 11447.000 | 1.00x | 121.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1126.374 | 1106.987–1149.256 | 3.03x | 24991.000 | 2.18x | 262.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3546.151 | 3427.961–3615.711 | 1.00x | 2389.000 | 1.00x | 144.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 9303.412 | 9157.380–9573.304 | 2.62x | 5911.000 | 2.47x | 203.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 4539.946 | 4327.120–4940.019 | 1.00x | 590.000 | 1.00x | 61.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 9092.725 | 8828.395–9323.304 | 2.00x | 2947.000 | 4.99x | 131.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 19144.385 | 18940.868–19832.864 | 1.00x | 1136.000 | 1.00x | 117.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 49730.947 | 49317.910–50479.698 | 2.60x | 3730.000 | 3.28x | 111.000 | 2250 | 250 |
| card-collection-60 | 1 | plain | 33606.241 | 33137.931–33720.122 | 1.00x | 4422.000 | 1.00x | 117.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 87039.168 | 86366.167–89162.221 | 2.59x | 9235.000 | 2.09x | 172.000 | 4209 | 1082 |
| mixed-scroll-300 | 50 | plain | 326.135 | 315.134–346.031 | 1.00x | 6626.000 | 1.00x | 125.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 389.483 | 378.714–415.612 | 1.19x | 14599.000 | 2.20x | 263.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1368.420 | 1333.365–1886.211 | 1.00x | 1794.000 | 1.00x | 168.000 | 74 | 4 |
| settings-17-values | 17 | facet | 3323.060 | 3272.236–3398.179 | 2.43x | 3631.000 | 2.02x | 273.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1218.973 | 1187.786–1231.226 | 1.00x | 300.000 | 1.00x | 77.000 | 225 | 0 |
| text-input-200 | 200 | facet | 2140.755 | 1991.598–2182.803 | 1.76x | 1986.000 | 6.62x | 122.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 689.150 | 675.153–698.938 | 1.00x | 727.000 | 1.00x | 88.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 674.332 | 665.866–710.810 | 0.98x | 2797.000 | 3.85x | 138.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 3083.864 | 3032.889–3118.879 | 1.00x | 684.000 | 1.00x | 177.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 12818.502 | 12511.313–13015.689 | 4.16x | 2488.000 | 3.64x | 292.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3567.451 | 3463.680–3677.426 | 1.00x | 411.000 | 1.00x | 132.000 | 199 | 52 |
| toast-stream-4 | 8 | facet | 8873.230 | 8629.137–8999.835 | 2.49x | 2017.000 | 4.91x | 178.000 | 269 | 59 |
| tabs-5-5-switches | 5 | plain | 885.404 | 854.326–923.945 | 1.00x | 536.000 | 1.00x | 146.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 3102.030 | 3035.176–3387.179 | 3.50x | 2905.000 | 5.42x | 240.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 29794.160 | 29131.718–30463.853 | 1.00x | 1906.000 | 1.00x | 131.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 50706.840 | 50280.694–51225.498 | 1.70x | 3212.000 | 1.69x | 323.000 | 1770 | 295 |
| navigation-5-6-cycles | 60 | plain | 24403.004 | 24139.104–24819.867 | 1.00x | 378.000 | 1.00x | 156.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 46235.212 | 45914.186–47353.448 | 1.89x | 2307.000 | 6.10x | 259.000 | 2184 | 360 |
| leaderboard-100 | 6 | plain | 4234.484 | 4218.544–4471.704 | 1.00x | 8318.000 | 1.00x | 137.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 9987.187 | 9902.819–10519.104 | 2.36x | 19648.000 | 2.36x | 269.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 53.289 | 50.044–61.935 | 1.00x | 2281.000 | 1.00x | 95.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 447.000 | 427.694–458.281 | 8.39x | 6432.000 | 2.82x | 220.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 553287.437 | 515760.505–568124.975 | 1.00x | 5941.000 | 1.00x | 191.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1115695.773 | 1088115.413–1158472.351 | 2.02x | 8710.000 | 1.47x | 689.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 3237.002 | 3161.953–3986.894 | 1.00x | 681.000 | 1.00x | 234.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 14511.529 | 14367.743–15079.956 | 4.48x | 2683.000 | 3.94x | 199.000 | 533 | 48 |
| input-type-switch-20 | 20 | plain | 13931.714 | 13772.989–14467.119 | 1.00x | 1031.000 | 1.00x | 110.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 20796.235 | 20460.261–20886.911 | 1.49x | 3292.000 | 3.19x | 155.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 8167.919 | 7792.702–11159.044 | 1.00x | 1081.000 | 1.00x | 103.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 11953.300 | 11769.578–12275.899 | 1.46x | 3115.000 | 2.88x | 150.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 72.837 | 67.636–76.843 | 1.00x | 568.000 | 1.00x | 76.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 2556.818 | 2414.695–2948.235 | 35.10x | 2676.000 | 4.71x | 113.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 303.233 | 302.703–336.315 | 1.00x | 418.000 | 1.00x | 122.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 661.289 | 628.208–1358.784 | 2.18x | 2272.000 | 5.44x | 218.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 416.273 | 397.218–452.039 | 1.00x | 308.000 | 1.00x | 90.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1457.638 | 1445.255–1636.470 | 3.50x | 2158.000 | 7.01x | 144.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 61043.057 | 60624.830–61986.029 | 1.00x | 4388.000 | 1.00x | 3301.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 83948.230 | 83381.306–87307.434 | 1.38x | 12399.000 | 2.83x | 4535.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3886.052 | 3863.681–3966.632 | 1.00x | 4612.000 | 1.00x | 141.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 27154.787 | 26555.533–27475.002 | 6.99x | 9616.000 | 2.08x | 242.000 | 1023 | 138 |
| modal-on-modal | 12 | plain | 14217.737 | 14141.505–14845.033 | 1.00x | 406.000 | 1.00x | 216.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 38100.197 | 37765.906–38876.108 | 2.68x | 2798.000 | 6.89x | 242.000 | 784 | 137 |
| button-native-scale-50 | 6 | plain | 629.639 | 604.613–648.445 | 1.00x | 1641.000 | 1.00x | 98.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 577.573 | 559.018–594.454 | 0.92x | 3838.000 | 2.34x | 184.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.64x | 3.40x |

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
