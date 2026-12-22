# Maintaining the benchmarks

This file owns the maintainer procedures for a comparison. The [README](../README.md#charter) owns the charter.

## Charter in practice

- Pin Compose, Facet, Verify and Execute in `pkg.luau` with a full commit. Keep `pkg.lock.luau` and the `.config.luau` aliases in step with it. Execute supplies the agent instruction audit and is not measured.
- Pin each third-party library in `dependencies.lock.luau` with its exact commit, tree, license status, notice paths and measured roots.
- Do not commit library source to this repository. `lute pkg install --vendor` puts the packages in the ignored `.lpm` directory. The sync tool puts the third-party libraries in the ignored `.lute/dependencies` directory.
- Publish only `like-for-like` results. In that mode every library loads through the loader in `comparisons/scene-composition/harness/upstream.luau` at optimization level 2. `as-shipped` mode is a diagnostic: it loads Compose through Lute `require` with its own directives.
- Do not remove a parity check to make a lane pass. Give an unsupported workload a reason of more than 20 characters.
- Name the documentation that you checked against each adapter in the commit message.
- Do not write numbers into a results file by hand. Copy each file as the [README](../README.md#results) describes. Take `headless-results.md` only from the artifact of a recorded **Library comparison** run, with its run link and source identities. Take a Studio file only from `studio.md` of one complete run on a clean committed HEAD, and keep its machine section. Do not run other heavy work on the machine during a run.

## Update a pinned library

1. For Compose, Facet, Verify or Execute, change `rev` in `pkg.luau` and the alias in `.config.luau`, then run `lute pkg install --vendor` and `lute run tools/check-packages.luau`. The new commit must contain a `pkg.luau`. For a third-party library, change the commit, tree and version in `dependencies.lock.luau`.
2. Run `lute run tools/sync-dependencies.luau`.
3. Run `lute run comparisons/scene-composition/compare.luau --verify` in both modes.
4. If a lane now fails parity, fix the adapter or record an unsupported reason. Do not change the library.
5. Run the full gate.

## Tell a real difference from noise

Two hosted runs can use different processors, and one run of each version cannot show a difference under about 5%. Before you call a library slower or faster:

1. Keep the tools, Verify and the workloads equal on both sides. Change only the library.
2. Run both versions on one machine. Alternate short processes and rotate their order in each round.
3. Put several copies of each version in folders whose names have the same length. The folder path changes the memory layout, so identical copies differ by up to 5% at the median and more than 10% at p95. More rounds do not remove this difference.
4. Compare the mean of the copies. Use the spread between the copies of one version as the error.
5. Count the executed blocks and the allocated memory of both versions. A block with more instructions still counts as one block, so equal counts do not prove equal time.
