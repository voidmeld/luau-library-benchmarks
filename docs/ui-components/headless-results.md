# UI components comparison

Harness revision: `495d18521f15f449df1336cd6371a153fbbe5425`. Facet: `0117a5371f4306e37d1aa7060ef474630abfe035`.

Measured on 2026-12-16 (UTC) on `ubuntu-latest` in [Library comparison run 49701971989](https://github.com/voidmeld/luau-library-benchmarks/actions/runs/49701971989).

Headless samples on the Verify reflection engine double. Each pair runs the same player task with Facet controls and with plain Instances. The plain lane uses no library; it builds its own StyleSheet with values copied from the Facet neutral theme. Each lane builds its theme StyleSheet at mount, so cold mounts and complete lifetimes include that setup cost in each lane. Parity compares the observable result of both lanes. Time is per complete workload sample, including its iteration count. Time range is the lowest and highest measured sample. Ratios divide by the plain lane; lower is smaller. Heap is the retained Luau heap estimate while the scene is mounted, less the heap before the scene was prepared. Teardown is the retained heap after the scene stops, less the same baseline. Heap ratios and heap means count a reading below 1 KiB as 1 KiB. Writes and Created count only the measured iterations. Every workload enters both geometric means; the summary gives the count. A ratio describes one workload on one host. It does not rank the quality of a library.

Loader fallbacks: none.

| Workload | Iterations | Lane | Median time (us) | Time range (us) | / plain | Median heap (KiB) | / plain | Teardown (KiB) | Writes | Created |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| main-menu-cold | 1 | plain | 2124.306 | 2098.969–2192.913 | 1.00x | 340.000 | 1.00x | 99.000 | 155 | 42 |
| main-menu-cold | 1 | facet | 17142.493 | 16943.964–17846.400 | 8.07x | 2051.000 | 6.03x | 235.000 | 1575 | 516 |
| hud-60-frames | 60 | plain | 1532.540 | 1510.408–1561.162 | 1.00x | 326.000 | 1.00x | 96.000 | 255 | 0 |
| hud-60-frames | 60 | facet | 3032.829 | 2990.981–3147.502 | 1.98x | 2050.000 | 6.29x | 210.000 | 254 | 0 |
| world-markers-50 | 100 | plain | 33084.993 | 31861.621–38660.814 | 1.00x | 2025.000 | 1.00x | 219.000 | 6206 | 1 |
| world-markers-50 | 100 | facet | 69331.261 | 67101.227–72548.690 | 2.10x | 4481.000 | 2.21x | 299.000 | 6255 | 1 |
| inventory-500 | 40 | plain | 361.141 | 353.226–392.870 | 1.00x | 11430.000 | 1.00x | 128.000 | 0 | 0 |
| inventory-500 | 40 | facet | 1161.648 | 1154.856–1211.461 | 3.22x | 24909.000 | 2.18x | 274.000 | 0 | 0 |
| shop-filter-200 | 10 | plain | 3473.323 | 3438.258–3526.302 | 1.00x | 2373.000 | 1.00x | 127.000 | 1033 | 0 |
| shop-filter-200 | 10 | facet | 9470.825 | 9365.819–9731.699 | 2.73x | 5893.000 | 2.48x | 202.000 | 934 | 14 |
| virtual-scroll-2000 | 15 | plain | 4389.575 | 4243.954–4480.033 | 1.00x | 566.000 | 1.00x | 68.000 | 1136 | 0 |
| virtual-scroll-2000 | 15 | facet | 9151.922 | 9085.959–9647.563 | 2.08x | 2916.000 | 5.15x | 199.000 | 968 | 9 |
| chat-append-250 | 250 | plain | 18806.849 | 18483.419–19088.222 | 1.00x | 1176.000 | 1.00x | 109.000 | 2250 | 250 |
| chat-append-250 | 250 | facet | 50404.841 | 50010.148–51410.009 | 2.68x | 3702.000 | 3.15x | 123.000 | 2250 | 250 |
| card-collection-60 | 1 | plain | 33212.831 | 32885.703–33659.071 | 1.00x | 4414.000 | 1.00x | 108.000 | 3611 | 782 |
| card-collection-60 | 1 | facet | 86435.025 | 86205.849–97244.406 | 2.60x | 9204.000 | 2.09x | 182.000 | 4209 | 1082 |
| mixed-scroll-300 | 50 | plain | 299.296 | 291.972–307.191 | 1.00x | 6633.000 | 1.00x | 125.000 | 50 | 0 |
| mixed-scroll-300 | 50 | facet | 400.785 | 392.529–509.887 | 1.34x | 14551.000 | 2.19x | 247.000 | 50 | 0 |
| settings-17-values | 17 | plain | 1313.570 | 1277.253–1373.883 | 1.00x | 1794.000 | 1.00x | 168.000 | 74 | 4 |
| settings-17-values | 17 | facet | 3428.670 | 3360.413–3557.950 | 2.61x | 3567.000 | 1.99x | 270.000 | 29 | 0 |
| text-input-200 | 200 | plain | 1203.827 | 1179.722–1271.081 | 1.00x | 300.000 | 1.00x | 86.000 | 225 | 0 |
| text-input-200 | 200 | facet | 2101.104 | 2075.697–2146.017 | 1.75x | 1986.000 | 6.62x | 167.000 | 225 | 0 |
| button-feedback-50 | 15 | plain | 671.999 | 655.869–716.511 | 1.00x | 735.000 | 1.00x | 96.000 | 0 | 0 |
| button-feedback-50 | 15 | facet | 701.454 | 681.065–772.225 | 1.04x | 2774.000 | 3.77x | 212.000 | 0 | 0 |
| stepper-segments-100 | 100 | plain | 3114.856 | 3013.208–3184.726 | 1.00x | 692.000 | 1.00x | 186.000 | 313 | 1 |
| stepper-segments-100 | 100 | facet | 12765.944 | 12676.308–13013.915 | 4.10x | 2465.000 | 3.56x | 364.000 | 304 | 0 |
| toast-stream-4 | 8 | plain | 3388.155 | 3322.222–3525.661 | 1.00x | 391.000 | 1.00x | 140.000 | 214 | 52 |
| toast-stream-4 | 8 | facet | 8797.464 | 8639.021–9298.716 | 2.60x | 2000.000 | 5.12x | 241.000 | 269 | 59 |
| tabs-5-5-switches | 5 | plain | 853.365 | 824.702–915.621 | 1.00x | 537.000 | 1.00x | 148.000 | 68 | 8 |
| tabs-5-5-switches | 5 | facet | 3299.270 | 3226.785–3314.367 | 3.87x | 2874.000 | 5.35x | 304.000 | 64 | 8 |
| radial-8-cycles | 32 | plain | 29533.838 | 29285.647–29977.583 | 1.00x | 1913.000 | 1.00x | 146.000 | 2335 | 417 |
| radial-8-cycles | 32 | facet | 51361.168 | 50808.271–53947.804 | 1.74x | 3171.000 | 1.66x | 378.000 | 1770 | 295 |
| navigation-5-6-cycles | 60 | plain | 24066.751 | 23864.104–24940.535 | 1.00x | 434.000 | 1.00x | 148.000 | 2070 | 360 |
| navigation-5-6-cycles | 60 | facet | 45178.963 | 44837.269–46984.678 | 1.88x | 2269.000 | 5.23x | 316.000 | 2184 | 360 |
| leaderboard-100 | 6 | plain | 4119.985 | 4081.443–4159.899 | 1.00x | 8310.000 | 1.00x | 121.000 | 512 | 0 |
| leaderboard-100 | 6 | facet | 10431.371 | 10300.408–11093.632 | 2.53x | 19616.000 | 2.36x | 286.000 | 805 | 0 |
| theme-swap-200 | 4 | plain | 45.755 | 42.458–54.902 | 1.00x | 2273.000 | 1.00x | 95.000 | 0 | 0 |
| theme-swap-200 | 4 | facet | 492.495 | 469.462–510.397 | 10.76x | 6366.000 | 2.80x | 179.000 | 0 | 0 |
| heavy-screen-20-cycles | 20 | plain | 550991.987 | 513532.684–590570.752 | 1.00x | 5941.000 | 1.00x | 175.000 | 60240 | 8040 |
| heavy-screen-20-cycles | 20 | facet | 1079927.394 | 1075360.559–1100456.557 | 1.96x | 9349.000 | 1.57x | 1215.000 | 60340 | 8080 |
| tile-transfer-10 | 21 | plain | 3159.681 | 3126.740–3187.222 | 1.00x | 665.000 | 1.00x | 195.000 | 229 | 25 |
| tile-transfer-10 | 21 | facet | 15499.369 | 14974.654–16147.563 | 4.91x | 2666.000 | 4.01x | 322.000 | 533 | 48 |
| input-type-switch-20 | 20 | plain | 13975.457 | 13723.479–14615.606 | 1.00x | 1047.000 | 1.00x | 124.000 | 1580 | 200 |
| input-type-switch-20 | 20 | facet | 20723.986 | 20625.903–23594.007 | 1.48x | 3222.000 | 3.08x | 219.000 | 1600 | 200 |
| localized-text-swap-50 | 10 | plain | 7982.502 | 7919.264–8211.998 | 1.00x | 1081.000 | 1.00x | 103.000 | 1450 | 0 |
| localized-text-swap-50 | 10 | facet | 11898.418 | 11715.939–12074.114 | 1.49x | 3093.000 | 2.86x | 215.000 | 1500 | 0 |
| text-size-preference-50 | 8 | plain | 70.111 | 66.984–79.037 | 1.00x | 552.000 | 1.00x | 60.000 | 0 | 0 |
| text-size-preference-50 | 8 | facet | 2463.056 | 2414.636–4030.869 | 35.13x | 2621.000 | 4.75x | 177.000 | 0 | 0 |
| phone-rotation-hub | 20 | plain | 288.015 | 279.389–834.500 | 1.00x | 418.000 | 1.00x | 114.000 | 20 | 0 |
| phone-rotation-hub | 20 | facet | 643.776 | 629.660–731.980 | 2.24x | 2261.000 | 5.41x | 291.000 | 20 | 0 |
| hud-composition-step-down | 10 | plain | 393.401 | 378.023–495.261 | 1.00x | 317.000 | 1.00x | 89.000 | 20 | 0 |
| hud-composition-step-down | 10 | facet | 1769.348 | 1759.079–1796.057 | 4.50x | 2077.000 | 6.55x | 220.000 | 60 | 0 |
| gamepad-grid-6x6 | 35 | plain | 60898.511 | 60419.140–61613.901 | 1.00x | 4268.000 | 1.00x | 3230.000 | 35 | 0 |
| gamepad-grid-6x6 | 35 | facet | 84375.503 | 83760.098–86847.735 | 1.39x | 12487.000 | 2.93x | 4398.000 | 35 | 0 |
| drag-reorder-100 | 20 | plain | 4155.380 | 3929.562–4353.359 | 1.00x | 4676.000 | 1.00x | 133.000 | 420 | 30 |
| drag-reorder-100 | 20 | facet | 26574.146 | 26460.554–28109.899 | 6.40x | 9596.000 | 2.05x | 253.000 | 1023 | 138 |
| modal-on-modal | 12 | plain | 14454.135 | 13941.100–15014.276 | 1.00x | 451.000 | 1.00x | 182.000 | 1302 | 163 |
| modal-on-modal | 12 | facet | 39973.003 | 39274.104–41447.131 | 2.77x | 2927.000 | 6.49x | 217.000 | 784 | 137 |
| button-native-scale-50 | 6 | plain | 634.348 | 621.765–648.004 | 1.00x | 1481.000 | 1.00x | 104.000 | 0 | 0 |
| button-native-scale-50 | 6 | facet | 663.303 | 592.501–712.414 | 1.05x | 4031.000 | 2.72x | 137.000 | 0 | 0 |

## Summary

| Lane | Workloads | Geometric mean time / plain | Geometric mean heap / plain |
| --- | ---: | ---: | ---: |
| plain | 30 | 1.00x | 1.00x |
| facet | 30 | 2.77x | 3.41x |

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
