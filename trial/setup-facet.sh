#!/bin/bash
# usage: setup-facet.sh old-facet head-facet branch-facet compose-fix
set -euo pipefail
repo=$PWD; work=$RUNNER_TEMP/work; mkdir -p "$work"
git clone --quiet https://github.com/josha/Facet "$work/facet"; git clone --quiet https://github.com/voidmeld/compose "$work/compose"
git -C "$work/compose" fetch --quiet origin "$4"
cd "$work/facet"; git fetch --quiet origin "$2" "$3"; git worktree add --quiet --detach "$work/head" "$2"; cd "$work/head"
rokit install --no-trust-check; lute setup; lute pkg install --vendor --locked; lute run tools/facet sync compose
cp "$repo/trial/scene.luau" bench/trial_scene.luau; cp "$repo/trial/scene_workload.luau" bench/trial_workload.luau; rm -f .git
arm() { # label facet-commit compose-commit
  cp -r "$work/head" "$work/$1"; cd "$work/$1"; cp src/headless.luau "$RUNNER_TEMP/headless.luau"
  rm -rf src; git -C "$work/facet" archive "$2" src | tar -x; [ -f src/headless.luau ] || cp "$RUNNER_TEMP/headless.luau" src/headless.luau
  mkdir -p src/vendor; cp -r "$work/head/src/vendor/compose" src/vendor/
  for d in src/vendor/compose .lpm/compose@*; do rm -rf "${d:?}/src"; git -C "$work/compose" archive "$3" src | tar -x -C "$d"; done
  echo "$1: Facet $(grep -o 'VERSION = "0[0-9.]*"' src/init.luau | head -1), Compose $(git -C "$work/compose" show "$3:pkg.luau" | grep -o 'version = "[0-9.]*"')"
}
arm a1 "$1" v0.8.12; arm b1 "$2" "$4"; for i in 2 3 4 5; do cp -r "$work/a1" "$work/a$i"; cp -r "$work/b1" "$work/b$i"; done
for v in a1 b1; do cd "$work/$v"; lute run bench/trial_scene.luau textinput-typing-storm "$v" | tail -1; done
