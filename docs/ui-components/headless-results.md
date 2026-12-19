# UI components comparison

Harness revision: `c89c7f011623c5cc41955e927366c787d7863df2`. Facet: `84742b81f2378c8211599377128537bfd6ea4e41`.

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 2069.283 | 2007.939–3042.315 | 1.00x | 359.000 | 1.00x | 116.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 2943.190 | 2911.431–3066.159 | 1.42x | 434.000 | 1.21x | 103.000 | 118 | 30 |
| hud-60-frames | 60 | plain | 1450.932 | 1396.030–1606.231 | 1.00x | 348.000 | 1.00x | 89.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 2849.416 | 2725.315–3037.046 | 1.96x | 419.000 | 1.20x | 123.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 33416.385 | 31381.445–37497.018 | 1.00x | 2084.000 | 1.00x | 212.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 69274.740 | 61117.634–75255.052 | 2.07x | 3000.000 | 1.44x | 274.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 466.829 | 447.644–535.406 | 1.00x | 12089.000 | 1.00x | 127.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1361.776 | 1230.531–1420.205 | 2.92x | 24606.000 | 2.04x | 251.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3226.940 | 3117.536–3525.896 | 1.00x | 2486.000 | 1.00x | 128.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 6521.065 | 6398.677–7280.459 | 2.02x | 4480.000 | 1.80x | 174.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 4129.751 | 3823.602–4534.475 | 1.00x | 587.000 | 1.00x | 44.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 8882.974 | 8677.592–9706.528 | 2.15x | 1330.000 | 2.27x | 136.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 16846.032 | 16154.123–17351.353 | 1.00x | 1179.000 | 1.00x | 72.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 52600.346 | 51604.060–53483.471 | 3.12x | 2055.000 | 1.74x | 196.000 | 2259 | 253 |
| card-collection-60 | 1 | plain | 31719.247 | 31374.446–32510.270 | 1.00x | 4696.000 | 1.00x | 116.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 96585.801 | 95682.699–97639.703 | 3.05x | 8160.000 | 1.74x | 181.000 | 4244 | 1093 |
| mixed-scroll-300 | 50 | plain | 286.112 | 280.032–451.491 | 1.00x | 6918.000 | 1.00x | 100.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 390.788 | 365.992–519.527 | 1.37x | 13697.000 | 1.98x | 259.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1587.806 | 1430.213–1754.677 | 1.00x | 1864.000 | 1.00x | 176.000 | 74 | 4 |
| settings-17-values | 17 | facet | 1532.765 | 1442.938–1754.116 | 0.97x | 2240.000 | 1.20x | 306.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1227.546 | 1200.426–1621.259 | 1.00x | 316.000 | 1.00x | 52.000 | 225 | 0 |
| text-input-200 | 200 | facet | 2071.318 | 2032.755–2136.509 | 1.69x | 342.000 | 1.08x | 116.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 743.855 | 698.290–777.347 | 1.00x | 782.000 | 1.00x | 96.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 754.004 | 736.662–767.379 | 1.01x | 1230.000 | 1.57x | 150.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 3217.585 | 3102.079–3337.468 | 1.00x | 706.000 | 1.00x | 161.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 10203.119 | 10028.523–10358.248 | 3.17x | 1010.000 | 1.43x | 298.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3333.930 | 3290.268–3697.547 | 1.00x | 387.000 | 1.00x | 136.000 | 205 | 52 |
| toast-stream-4 | 8 | facet | 10193.387 | 9641.792–11336.940 | 3.06x | 358.000 | 0.93x | 170.000 | 295 | 68 |
| tabs-5-5-switches | 5 | plain | 815.419 | 782.568–955.169 | 1.00x | 571.000 | 1.00x | 124.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 2031.985 | 1942.478–2241.054 | 2.49x | 1365.000 | 2.39x | 262.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 29697.067 | 28723.665–31381.353 | 1.00x | 1993.000 | 1.00x | 188.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 55539.637 | 54259.574–58828.051 | 1.87x | 1569.000 | 0.79x | 327.000 | 1826 | 313 |
| navigation-5-6-cycles | 60 | plain | 22796.307 | 21746.674–23736.849 | 1.00x | 481.000 | 1.00x | 148.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 50255.088 | 49511.503–55396.211 | 2.20x | 614.000 | 1.28x | 277.000 | 2289 | 375 |
| leaderboard-100 | 6 | plain | 4631.293 | 4169.294–5305.410 | 1.00x | 8884.000 | 1.00x | 119.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 10135.062 | 9674.064–13614.221 | 2.19x | 19241.000 | 2.17x | 274.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 62.787 | 46.737–70.641 | 1.00x | 2357.000 | 1.00x | 95.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 226.281 | 215.963–303.726 | 3.60x | 5040.000 | 2.14x | 166.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 511806.506 | 491074.359–530315.981 | 1.00x | 6101.000 | 1.00x | 167.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1210434.310 | 1188685.553–1239153.013 | 2.37x | 7536.000 | 1.24x | 708.000 | 60380 | 8080 |
| tile-transfer-10 | 21 | plain | 3161.637 | 3039.541–3572.453 | 1.00x | 715.000 | 1.00x | 219.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 13057.809 | 11776.702–14212.370 | 4.13x | 1110.000 | 1.55x | 260.000 | 372 | 54 |
| input-type-switch-20 | 20 | plain | 13686.829 | 13091.239–14487.168 | 1.00x | 1049.000 | 1.00x | 125.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 22796.252 | 21334.289–24736.515 | 1.67x | 1664.000 | 1.59x | 198.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 8464.267 | 7612.702–10590.535 | 1.00x | 1159.000 | 1.00x | 72.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 11891.187 | 11295.908–12659.376 | 1.40x | 1589.000 | 1.37x | 176.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 81.031 | 75.450–100.207 | 1.00x | 641.000 | 1.00x | 75.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 110.266 | 89.988–126.576 | 1.36x | 1061.000 | 1.66x | 121.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 317.622 | 310.418–417.688 | 1.00x | 451.000 | 1.00x | 130.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 717.376 | 659.388–1220.212 | 2.26x | 688.000 | 1.53x | 161.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 390.888 | 366.312–416.185 | 1.00x | 337.000 | 1.00x | 48.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1763.625 | 1721.726–1914.906 | 4.51x | 479.000 | 1.42x | 140.000 | 50 | 0 |
| gamepad-grid-6x6 | 35 | plain | 74832.473 | 74389.779–75570.898 | 1.00x | 4299.000 | 1.00x | 3251.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 100914.463 | 100490.834–102876.928 | 1.35x | 5442.000 | 1.27x | 3995.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 3621.344 | 3542.476–4343.779 | 1.00x | 4953.000 | 1.00x | 150.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 29641.670 | 28531.722–31288.446 | 8.19x | 8585.000 | 1.73x | 233.000 | 917 | 145 |
| modal-on-modal | 12 | plain | 13953.648 | 13195.627–14205.177 | 1.00x | 426.000 | 1.00x | 216.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 43562.003 | 42671.305–44922.708 | 3.12x | 1306.000 | 3.07x | 268.000 | 901 | 169 |
| button-native-scale-50 | 6 | plain | 665.449 | 639.050–700.124 | 1.00x | 1615.000 | 1.00x | 104.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 767.248 | 750.187–786.274 | 1.15x | 2396.000 | 1.48x | 179.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.19x | 1.55x |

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
