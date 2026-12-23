# Method

Describes the scene composition comparison in `comparisons/scene-composition`. The [README](../../README.md) holds the charter and [disclosure](../../README.md#disclosure).

## Run

```bash
lute pkg install --vendor
lute run tools/sync-dependencies.luau
lute run comparisons/scene-composition/compare.luau --verify --out build/parity
lute run comparisons/scene-composition/compare.luau --out build/scene-composition-comparison
```

Flags: `--filter text` selects workload ids, `--out dir` sets output directory, `--mode like-for-like|as-shipped` (default and published: `like-for-like`), `--verify` runs parity only, `--shard i/n`, `--weights path`, `--record-weights path`, and `--merge dir...` merges shard outputs into one `comparison.md` and `report.json`. The manual **Library comparison** workflow runs 8 `ubuntu-latest` shards using `comparisons/scene-composition/ci-weights.json`, merges them, and checks floor and regression.

### Calibration

Each timing collection measures a CPU yardstick (16 warmup batches, 32 samples of 64 calls) before and after its lanes. If medians drift > 25% of their mean or spread fails, the attempt is rejected (up to 4 attempts; a 4th rejection fails the collection). UI components uses the same yardstick.

## Dependencies

Compose, Facet, Verify, and Execute are `lute pkg` packages pinned by full commit in `pkg.luau` / `pkg.lock.luau` and installed into `.lpm` (aliased in `.config.luau`, checked by `tools/check-packages.luau`). Third-party libraries are pinned in `dependencies.lock.luau` and sparse-checked out into `.lute/dependencies` by `tools/sync-dependencies.luau`, which verifies commits, trees, remotes, clean checkouts, and license notices.

The loader reads only declared measured roots without modifying library source, resolves Roblox/Nevermore/React module layouts, and gives each library an isolated cost-model environment and module cache. Fusion stays on its latest non-prerelease GitHub release (upstream `main` keeps the same `For/Disassembly.luau` reuse bug). All other libraries pin their release tags or exact default-branch commits (`signals`, `compose`).

## Compilation modes

- **`like-for-like` (default, published):** Every library loads through `comparisons/scene-composition/harness/upstream.luau` with `--!optimize 2` and no `--!native` (matching live Roblox interpreter optimization level 2). Rather than a custom environment table (which disables Luau fast paths), the loader prepends a single `local ... = ...;` binding for cost-model globals, assigned globals, `script`, and `require`. Files that cannot take the binding fall back to a cost-model environment table and are disclosed in `comparison.md`.
- **`as-shipped` (diagnostic):** Loads Compose via native Lute `require` (`--!native` + `--!optimize 2`) while other libraries compile at `luau.compile` default level 1. Shows native/optimization effects rather than library design.

## Support

`Yes` = implemented and parity-checked. `W` = implemented with disclosed lane workaround. `U` = unsupported with a stated reason.

| Workload ids | Plain | Blend | Compose | Fusion | React | Vide |
| --- | --- | --- | --- | --- | --- | --- |
| `update-leaf`, `update-batched`, `update-repeated` | Yes | Yes | Yes | Yes | Yes | Yes |
| `branch-swap` | Yes | Yes | Yes | Yes | Yes | Yes |
| `keyed-prepend`, `keyed-insert` | Yes | Yes | Yes | W | Yes | Yes |
| `keyed-shuffle` | Yes | Yes | Yes | Yes | Yes | Yes |
| `events` | Yes | Yes | Yes | Yes | Yes | Yes |
| `animate-many` | Yes | Yes | Yes | Yes | U | Yes |
| `status-panel`, `scene-3d` | Yes | Yes | Yes | Yes | Yes | Yes |
| `rows-create-1000`, `rows-update-every-10th` | Yes | Yes | Yes | Yes | Yes | Yes |
| `rows-swap`, `rows-create-10000` | Yes | Yes | Yes | Yes | Yes | Yes |
| `rows-remove-one` | Yes | Yes | Yes | W | Yes | Yes |
| `rows-append-1000`, `rows-clear`, `library-load` | Yes | Yes | Yes | Yes | Yes | Yes |

Other lanes across those 19 workloads:

| Lane | Supported | Unsupported | Unsupported workload ids and reasons |
| --- | --- | --- | --- |
| Roact | 18 | 1 | `animate-many`: Roact does not include a spring. |
| Seam | 19 | 0 | None. |
| signals | 18 | 1 | `animate-many`: Signals does not include a spring or animation solver. |
| React + Reflex | 18 | 1 | `animate-many`: React does not include a spring. |
| Fusion + Charm | 19 | 0 | None (`keyed-prepend`, `keyed-insert`, `rows-remove-one` use the Fusion row identity workaround). |
| Roblox React | 18 | 1 | `animate-many`: React does not include a spring. |

`library-load` is unsupported for Compose in `as-shipped` mode because Lute caches native `require` modules per worker.

### Fusion row identity workaround

At the pinned Fusion release, `ForPairs`/`ForValues` (`src/State/For/Disassembly.luau`) can reassign a removed key's scope to a retained key ([dphfox/Fusion#397](https://github.com/dphfox/Fusion/issues/397)), violating retained-Instance parity on `keyed-prepend`, `keyed-insert`, `rows-remove-one`, `filter-as-you-type`, `tree-expand-collapse`, and `table-sort-filter`. On those six workloads, Fusion and Fusion + Charm cache each row's Instance in a lane-owned `scoped()` cleaned up via an `Observer` when the row leaves. Results mark those rows `(workaround)` and include them in summaries.

## The plain lane

Hand-written imperative Luau receives the exact same shared inputs as library lanes. It reconciles lists by id, writes `LayoutOrder` only on moved rows (no Instance property readbacks), and keeps one record per `rows-*` row. It performs one host drain per update (except `library-load`), runs a 0.3s/damping-1/120Hz spring in `animate-many`, coalesces local writes in `update-repeated`, and applies direct derived/form/table updates.

Parity requires exact Instance creation/destruction counts equal to `plain`, at least as many connections as `plain` (except `animate-many`), strict mid-flight spring progress at frame 5, and `Size`/`Position` in `events`. `tools/check-floor.luau` fails if every sample of a library lane beats every `plain` sample, and flags medians < 0.9× `plain` or excess `plain` work.

## Large game lists

Each row is a `Frame` with 2 `TextLabel`s and 2 `TextButton`s (5 Instances), reactive label/selection (`BackgroundTransparency`), and `LayoutOrder`. Actions run once per sample on pre-built state (25 measured / 5 warmup; `rows-create-10000` uses 5 measured / 1 warmup). Parity enforces exact creation/destruction, retained row identity, and zero redundant writes to unchanged properties.

| Workload | Game task | One measured action | Required engine work |
| --- | --- | --- | --- |
| `rows-create-1000` | 1,000-player leaderboard | Fill empty keyed list with 1,000 rows | Create 5,000 Instances |
| `rows-update-every-10th` | Sparse leaderboard update | Append ` · new best` to rows 1, 11, ..., 991 | Write 100 `Text` properties |
| `rows-swap` | Swap inventory slots | Swap rows 2 and 999 of 1,000 | Write 2 `LayoutOrder` properties |
| `rows-remove-one` | Remove inventory item | Remove row 500 of 1,000 | Destroy 5 Instances; update 500 `LayoutOrder`s |
| `rows-create-10000` | 10,000-row catalog | Fill empty keyed list with 10,000 rows | Create 50,000 Instances |
| `rows-append-1000` | Load next server page | Append 1,000 rows to 1,000 existing | Create 5,000 Instances; 0 writes to existing |
| `rows-clear` | Clear chat log | Remove all 1,000 rows | Destroy 5,000 Instances; 0 writes |
| `library-load` | Initialize UI library | Fresh env/module cache: execute library + mount 1 `Frame` | Reuses compiled bytecode; reports init + root mount |

### Game and app UI workloads

All 12 lanes support these 11 workloads (9 measured / 2 warmup samples; Fusion lanes use the row identity workaround on the 3 keyed-list workloads).

| Workload | Operation | Parity check |
| --- | --- | --- |
| `derived-diamond` | Diamond graph (`x -> 2x, x+10 -> sum`), 3 updates | Glitch-free: 1 recompute, 1 text write per update |
| `derived-chain-100` | 100 chained derived increments, 3 updates | Final value, 1 text write per update |
| `derived-fan-in-1000` | Sum 1,000 sources, mutate first source, 3 updates | Exact total, 1 text write per update |
| `filter-as-you-type` | Filter/sort 500 records typing `crystal1` + clear | 9 checkpoints: exact ids/order, minimal writes, retained identity |
| `theme-propagation` | Swap theme across 1,000 text consumers 3× | All values, 1,000 text writes per swap |
| `hud-per-frame` | Batch-update 20 formatted readouts for 60 frames | All values, 20 text writes per frame |
| `teardown-under-load` | Mount 2,000 nodes, 3 pulses, close, 3 pulses | 0 writes after close; baseline counts; weak-ref collection |
| `open-close-retention` | Open/close 500-node page 10× (3 pulses live/dead) | Baseline counts, weak-ref collection, `memory/growth` table |
| `tree-expand-collapse` | 10 roots / 100 branches / 2,000 leaves keyed tree | 7 checkpoints: retained identity, remembered open branches |
| `form-validation` | 20 fields with per-field + summary validation (44 edits) | Exact messages/summary, minimal writes, 0 node churn |
| `table-sort-filter` | 1,000 8-column rows across 6 sort/filter checkpoints | Exact order/tie-break by id, retained identity, minimal writes |

Heap readings run in fresh environments (baseline = loaded library, nothing mounted; `Heap` = mounted − baseline; `Teardown` = released − baseline; readings < 1 KiB floor to 1 KiB). Lifetime workloads also record `memory/growth` across 3 samples.

## Adapters

Every adapter uses public documented APIs from its pinned source:

| Lane | Reviewed references | Pattern |
| --- | --- | --- |
| Blend | [Blend API](https://quenty.github.io/NevermoreEngine/api/Blend/), `Blend.lua` | `State`, `Computed`, `Shared`, `Throttled`, `ComputedPairs` inner Maid, `Rx.distinct`, `Spring`. |
| Compose | `docs/api.md`, `docs/ownership.md`, `src/core`, `src/roblox` | Cells, owned `formula`, `createContext`/`provide`/`read`, `keyed`, `show`, `event`, `batch`, springs. |
| Fusion (+ Charm) | [ForPairs](https://elttob.uk/Fusion/0.3/tutorials/tables/forpairs/), [Scopes](https://elttob.uk/Fusion/0.3/tutorials/fundamentals/scopes/), `Disassembly.luau`, Charm `src` | Scoped Instances, `Computed`, `Contextual`, `ForPairs`/`ForValues` (+ row identity workaround on 6 workloads); Charm atoms/batch bridged into Fusion scopes. |
| React, Roblox React (+ Reflex) | [ReactRoblox API](https://react-luau.dev/api-reference/react-roblox/), [React API](https://react-luau.dev/api-reference/react/), Reflex `createProducer.lua` | Production `createRoot`, `flushSync` at boundaries, `useMemo`/`React.memo`, property bindings, `createContext`; `react-upstream` enables shipped `SafeFlags` trims; Reflex bridges via batched `patch` + `flush`. |
| Roact | [Bindings and Refs](https://roblox.github.io/roact/advanced/bindings-and-refs/), [Context](https://roblox.github.io/roact/advanced/context/), `RobloxRenderer.lua` | Bindings, `PureComponent` rows, named fragments, `createContext`. |
| Seam | `ForPairs.md`, `Computed.md`, `using-scopes.md`, `StateManager.luau` | Scopes, `Value`, `Computed`, `ForPairs` inner scopes, `Batch`, springs, explicit state injection. |
| Signals | [Signals README](https://github.com/Roblox/signals#usage), `Signals.lua` | `createSignal`, `createComputed`, tracked effects with retained disposers, batching, adapter host bridge. |
| Vide | `10-cleanup.md`, `values.luau`, `show.luau`, `derive.luau`, `context.luau` | Sources, `derive`, `context`, `values` (native indices), `show`, scoped cleanup (`defaults = true`, `strict = false`). |

## Output

Writes `comparison.md`, `report.json`, `stored.json`, `context.json`, and `gate/`. Ratios floor times < 1 µs to 1 µs and heaps < 1 KiB to 1 KiB. Compare geometric means alongside each lane's measured workload count.

## Results

- [Headless results](headless-results.md)
