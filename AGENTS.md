# Maintainer rules

This repository compares the performance of Luau libraries as they ship. Read the owner of your change before you edit.

## Where things are

| Task | Search from the root | Owner |
| --- | --- | --- |
| Set up or open a pull request | `rg -n 'Set up' CONTRIBUTING.md` | [Contributing](CONTRIBUTING.md) |
| Learn the charter or read a result | `rg -n '^## Charter' README.md` | [README](README.md#charter) |
| Change a scene composition workload or lane | `rg -n '^## Support' docs/scene-composition/method.md` | [Method](docs/scene-composition/method.md) |
| Change a UI component workload or lane | `rg -n '^## Workload catalog' docs/ui-components/method.md` | [Method](docs/ui-components/method.md) |
| Update a pinned library or edit a results file | `rg -n 'Update a pinned library' docs/MAINTAINING.md` | [Maintaining](docs/MAINTAINING.md) |
| Decide whether a library became slower | `rg -n 'Tell a real difference' docs/MAINTAINING.md` | [Maintaining](docs/MAINTAINING.md#tell-a-real-difference-from-noise) |
| Change a check or the Gate | `rg -n 'producers' tools/gate.luau` | [Gate](tools/gate.luau), [config](tools/checks-config.luau), [audit policy](tools/agentic.policy), [bloat policy](tools/bloat.policy) |

## Rules for code

- Write all automation in strict Luau and run it with Lute. Do not add Python, shell scripts or Lune.
- Do not use the `any` type. Use concrete types or narrow `unknown`. The `type-policy` producer checks this rule.
- Do not use type casts (`::`). The only exceptions are the boundary files that `tools/check-no-any.luau` lists, each with its reason.
- Do not add explanatory comments. Keep tool directives and required license notices. The `comments` producer checks this rule.
- Write each test as a Verify case. Declare `local describe, it, expect = Test.describe, Test.it, Test.expect` one time per specification.
- After you add or remove a specification, run `lute run tools/check-test-manifest.luau --write`.
- Use the Verify dependency for registration, assertions, execution, gates and reports. Do not add a separate test harness.

## Validate

- During edits, run focused checks through the gate. For example: `lute run tools/gate.luau --only tests` or `lute run tools/gate.luau --file tests/tools/framework-comparison.lute.verify.luau`.
- Commit the change. Then run `lute run tools/gate.luau` one time on the clean HEAD. The full gate includes format, lint, both type solvers, the specifications, parity in both modes, the agent instruction audit and the clean-clone check.
- Do not change verified bytes after the gate.
- The audit policy leaves out the generated results files, which record run output and run dates.

## Repository

Changes use a pull request to `main` and the required `Gate` check. Do not push directly to `main`. Do not bypass a failing check.

Use Simplified Technical English for documentation. Keep API names and identifiers unchanged. Use one term for each concept.
