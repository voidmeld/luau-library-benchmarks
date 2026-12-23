# Luau library benchmarks

This repository compares Luau libraries as they ship. Every comparison verifies parity across lanes before measuring time and retained Luau heap, with a library-free `plain` lane as the baseline (`ratio = lane / plain`). These benchmarks inform architectural choices and highlight optimization opportunities; they do not rank library quality. Corrections, workloads, and adapter improvements from library maintainers are welcome.

## Comparisons

| | Scene composition | UI components |
| --- | --- | --- |
| Measures | Roblox scene composition libraries | A Roblox UI control library |
| Lanes | Blend, Compose, Fusion, Fusion with Charm, React Lua, React with Reflex, Roblox React Lua, Roact, Roblox signals, Seam, Vide | [Facet](https://github.com/josha/Facet) |
| Workloads | 30 | 30 |
| Method | [Method](docs/scene-composition/method.md) | [Method](docs/ui-components/method.md) |
| Headless CI results | [Headless](docs/scene-composition/headless-results.md) | [Headless](docs/ui-components/headless-results.md) |

Each lane runs every workload its library supports; unsupported workloads state a reason and workarounds disclose what they measure.

## Disclosure

- The maintainers of Facet wrote both lanes of the UI components comparison; review its `plain` lane as strictly as Facet.
- The maintainer of this repository also maintains Compose; hold Compose to the same review as every other lane. Maintainers may open an issue or PR to improve or replace their library's adapter.

## Charter

1. **Measure each library as it ships, compiled the same way.** Load pinned published source through the shared loader at `--!optimize 2` (live Roblox level) without native code; never edit library statements.
2. **Do not modify library source.** Use the loader fallback if a file cannot take global binding, and disclose fallbacks in results.
3. **Check parity before timing.** Every lane must match observable results, intermediate states, retained identity, and teardown; failed parity gets no timing.
4. **Warm each library.** Load once per worker (except `library-load`, which uses a fresh module cache per sample), then run unmeasured warmup samples before measurement.
5. **Collect garbage before each sample.** Run two full GC cycles after setup and before starting the timer.
6. **Rotate lane order.** Each workload starts on a different lane so no lane always runs first or last.
7. **Use one driver for all lanes.** Adapters use documented public APIs through the shared driver.
8. **Explain unsupported workloads.** Missing support requires a reason; unreasoned omissions fail parity.
9. **Publish only recorded runs.** Every published number comes from a recorded run with exact source identities.

## Run the comparisons

Install [Rokit](https://github.com/rojo-rbx/rokit) and Git, then run from the repository root:

```bash
rokit install --no-trust-check
lute setup
lute pkg install --vendor
lute run tools/sync-dependencies.luau
lute run comparisons/scene-composition/compare.luau --verify --out build/scene-composition-parity
lute run comparisons/scene-composition/compare.luau --out build/scene-composition-comparison
lute run comparisons/ui-components/compare.luau --verify --out build/ui-components-parity
lute run comparisons/ui-components/compare.luau --out build/ui-components-comparison
```

`--verify` runs parity only; `--filter text` selects workload ids. Run `lute run tools/gate.luau` to execute the full gate (format, lint, strict types, specs, parity, provenance, license, clean-clone).

## Result format

Headless comparisons write `comparison.md` (table, workarounds, summary, source identities, fallbacks), `report.json` (raw samples, calibration, parity, heap), `context.json` (scene composition), and `gate/` evidence. Each row reports median sample time (µs), mounted retained Luau heap (KiB), and ratios relative to `plain` (lower is smaller). Headless runs measure Luau work against a cost model / reflection double, not rendering, layout, or input time.

## Results

Published results are headless CI runs from the manual **Library comparison** workflow (`docs/scene-composition/headless-results.md` and `docs/ui-components/headless-results.md`). Each file records its workflow run link and pinned source commits.

## Documents

- Scene composition: [method](docs/scene-composition/method.md), [headless results](docs/scene-composition/headless-results.md).
- UI components: [method](docs/ui-components/method.md), [headless results](docs/ui-components/headless-results.md).
- [Maintainer rules](AGENTS.md), [maintaining](docs/MAINTAINING.md), [contributing](CONTRIBUTING.md).

## Libraries and licenses

The harness is [MIT](LICENSE). No library source is committed; installs preserve each library's license notice.

`pkg.luau` / `pkg.lock.luau` (`lute pkg`):

| Package | Repository | License |
| --- | --- | --- |
| Verify | [voidmeld/verify](https://github.com/voidmeld/verify) | MIT |
| Compose | [voidmeld/compose](https://github.com/voidmeld/compose) | MIT |
| Facet | [josha/Facet](https://github.com/josha/Facet) | MIT |
| Execute | [voidmeld/execute](https://github.com/voidmeld/execute) | MIT |

`dependencies.lock.luau` (`tools/sync-dependencies.luau` sparse checkout):

| Library | Repository | Version | License notice |
| --- | --- | --- | --- |
| fusion | [dphfox/Fusion](https://github.com/dphfox/Fusion) | 0.3 | LICENSE (MIT) |
| vide | [centau/vide](https://github.com/centau/vide) | 0.4.1 | LICENSE.md (MIT) |
| react | [jsdotlua/react-lua](https://github.com/jsdotlua/react-lua) | 17.2.1 | LICENSE (MIT) |
| luau-polyfill | [jsdotlua/luau-polyfill](https://github.com/jsdotlua/luau-polyfill) | 1.2.7 | LICENSE (MIT) |
| symbol | [jsdotlua/symbol-luau](https://github.com/jsdotlua/symbol-luau) | 1.0.1 | LICENSE.txt (MIT) |
| react-promise | [jsdotlua/roblox-lua-promise](https://github.com/jsdotlua/roblox-lua-promise) | 3.5.0 | LICENSE (MIT) |
| blend | [Quenty/NevermoreEngine](https://github.com/Quenty/NevermoreEngine) | 12.55.0 | LICENSE.md (MIT) |
| roact | [Roblox/roact](https://github.com/Roblox/roact) | v1.4.4 | LICENSE.txt (MIT) |
| seam | [MiaGobble/Seam](https://github.com/MiaGobble/Seam) | v2.0 | LICENSE (MIT) |
| signals | [Roblox/signals](https://github.com/Roblox/signals) | 0.9.1 | LICENSE (MIT) |
| reflex | [littensy/reflex](https://github.com/littensy/reflex) | v4.3.1 | LICENSE.md (MIT) |
| charm | [littensy/charm](https://github.com/littensy/charm) | charm-v0.11.1 | LICENSE (MIT) |
| react-upstream | [Roblox/react-luau](https://github.com/Roblox/react-luau) | 17.3.14 | LICENSE (MIT) |
| polyfill-upstream | [Roblox/luau-polyfill](https://github.com/Roblox/luau-polyfill) | 1.2.5 | LICENSE (MIT) |
| promise-upstream | [Roblox/roblox-lua-promise](https://github.com/Roblox/roblox-lua-promise) | v3.5.0 | LICENSE (MIT) |
| symbol-upstream | [Roblox/symbol-luau](https://github.com/Roblox/symbol-luau) | v1.0.0 | LICENSE.txt (MIT) |
| reflex-promise | [evaera/roblox-lua-promise](https://github.com/evaera/roblox-lua-promise) | v4.0.0 | LICENSE (MIT) |
