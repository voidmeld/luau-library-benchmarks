# UI components comparison

Compares [Facet](https://github.com/josha/Facet) against a library-free `plain` lane across 30 complete player UI tasks. `plain` uses Roblox Instances, native layouts, a hand-built `StyleSheet` (`workloads/plain-theme.luau`, copying Facet's neutral Dark theme tokens and motion constants with `pl-` tags), and plain Luau state — no Facet or Compose imports (reading library fields on `world` fails the run). Both lanes build their own `StyleSheet` on mount, so cold mounts include theme setup.

## Disclosure

Facet's maintainers wrote both lanes; review `plain` as strictly as Facet. `plain` implements the player-visible behavior each task reaches (focus/selection, Return/Space activation at priority 5000 when no TextBox has focus, modal traps, drag feedback, `GetTextBoundsAsync` same-length width reservation with a 2×4096 cache, motion), without copying unreached internal Facet policy.

## Parity and motion

Because Facet adds control chrome, parity compares lane-independent observations (`S.observe`) on shared named nodes: text, visibility, styled paint/typography, `SelectedObject`, enabled input contexts/priorities, rounded layout geometry, and task-specific invariants (retained Instance identity, fill fractions, selection traps, non-empty action delivery). One frame after teardown, Instance and connection counts must return to baseline. The floor check follows the [scene composition method](../scene-composition/method.md#the-plain-lane).

Dialog, toast, radial, and transfer use `TweenService` in `plain` and public control motion in Facet with identical theme durations and easings; navigation and tabs disable transitions. `button-feedback-50` and `button-native-scale-50` use native `StyleRule` transitions in both lanes.

## Workload catalog

| Workload | Task and observations |
| --- | --- |
| `main-menu-cold` | Install theme StyleSheet and mount title, 6 actions, footer; check text, paint, geometry. |
| `hud-60-frames` | Update health, ammo, coins, timer for 60 frames; check text, fill, paint, geometry. |
| `world-markers-50` | Update 50 BillboardGui labels adorned to Parts (`UI.worldSurface`); check text, paint, placement. |
| `inventory-500` | Select retained slots in a 10-column grid; check key, settled selected plate, retained labels/targets, edge/neighbor geometry. |
| `shop-filter-200` | Filter 200 retained actions via TextBox (including empty/missing); check visible rows, paint, geometry, canvas, editing contexts. |
| `virtual-scroll-2000` | Scroll a 400px window through 2,000 rows (2-row overscan; 15-row pool in `plain`); check positions, text, canvas, first/last rows. |
| `chat-append-250` | Append messages keeping last 100; check order by position, canvas, oldest/newest. |
| `card-collection-60` | Mount 60 cards in 128px grid cells (theme outside step); check artwork, title, caption, paint, geometry. |
| `mixed-scroll-300` | Scroll retained text, action, and card rows; check content, canvas, visible rows, paint. |
| `settings-17-values` | Activate 10 toggles, set 4 sliders, activate 3 picker segments; check readouts, fills, thumbs, paint. |
| `text-input-200` | Type into validated TextBox with arrow-key contexts, cancel via Escape/ButtonB at char 100, refocus; check text, paint, contexts. |
| `button-feedback-50` | Cycle Hover/Press/Idle on 15 of 50 buttons; check transitional and settled paint. |
| `stepper-segments-100` | Step bounded quantity and segmented choice (1 frame/change); check readout, dimmed limits, segment paint, fill slide. |
| `toast-stream-4` | Show/expire 4 toasts (`width = "fill"`, max 3 shown, 8 queued); check messages, stack geometry/paint, entry fade. |
| `tabs-5-5-switches` | Activate 5 tabs; check page, retained pages, tab ink/underline, selection, L1/R1 contexts. |
| `radial-8-cycles` | Open donut ring (`ringWidth = 96`, `contentFit = "none"`) and activate Wave; check commit, scrim/sector paint, geometry, contexts. |
| `navigation-5-6-cycles` | Push 5 pages, activate Back on each; check title, Back button, retained content, restored focus, back context. |
| `leaderboard-100` | Sort 100 retained rows by name, update scores, scroll, toggle Score asc/desc, update again; check order, headers, scroll reset, plates. |
| `theme-swap-200` | Swap content color on 200 buttons and back; check color token and transitional/settled paint. |
| `heavy-screen-20-cycles` | Replace 200-action + 200-text scroll view 20 times in one ScreenGui; check fresh lifetimes, release, teardown. |
| `tile-transfer-10` | Pick up 10 tiles with Return and drop in second grid; check parent, held text, preview geometry/shrink, contexts, cleanup. |
| `gamepad-grid-6x6` | Snake-walk 36 cells via D-pad; check focus, native selection, priority-200 contexts at every cell. |
| `input-type-switch-20` | Switch preferred-input fact (keyboard/gamepad) on 20 controls (`UI.environment().effectiveInput`); check prompts, geometry, paint. |
| `phone-rotation-hub` | Resize retained hub between portrait and landscape (`AdaptiveStack` / `isLandscape`); check geometry, paint, retained actions. |
| `text-size-preference-50` | Cycle 4 authored text-size ranks (`environment.preferredTextSize`); check styled `TextSize` and geometry. |
| `localized-text-swap-50` | Swap 50 labels between English and German via shared `LocalizationTable` translators; check text, identity, `AutoLocalize`, paint. |
| `hud-composition-step-down` | Resize HUD between 800 and 400 units (`Composition` + `Region`); check visibility, geometry, identity, pop scale. |
| `drag-reorder-100` | Drag row 1 past row 5 ten times in a retained 100-row list (`VirtualList` `reorderable` / `UIDragDetector`); check drop line, cancel context, travel, order, identity. |
| `modal-on-modal` | Open inner confirmation over outer dialog and close in stack order; check titles, traps, acceptance, inputs, focus restoration. |
| `button-native-scale-50` | Toggle native `StyleRule` scale state on 50 button faces; check settled/transitional Scale and stable hit bounds. |

## Headless run

Runs against the Verify reflection engine double, loading Facet through the shared like-for-like loader (`--!optimize 2`, no native code, unchanged source). Parity runs in a full native double (simulated layout, StyleSheet cascade, selection validation, simulated input host); timing omits layout/StyleSheet solving except where required (traversal, rotation, composition, reorder).

After mounting, both lanes settle for 30 frames before first observation/timing (cold-mount and lifetime workloads mount inside timed steps). Timing takes 9 measured samples after 2 warmups using the [scene composition calibration](../scene-composition/method.md#calibration), 3 retained-heap readings, and 1 instrumented write/creation pass. Both geometric means include all 30 workloads (heap readings below 1 KiB floor to 1 KiB).

```bash
lute run comparisons/ui-components/compare.luau --verify
lute run comparisons/ui-components/compare.luau --out build/ui-components-comparison
```

Flags: `--filter text` selects workload ids, `--out dir` sets the output directory, and `--verify` runs parity only. `--shard i/n` runs one share of the workloads, `--weights path` balances the shares by recorded workload times, and `--record-weights path` records the workload times. `--merge dir...` merges shard outputs into one `comparison.md` and `report.json`. The manual **Library comparison** workflow runs 6 `ubuntu-latest` shards using `comparisons/ui-components/ci-weights.json`, merges them, and checks floor and regression.

## Results

- [Headless results](headless-results.md)
