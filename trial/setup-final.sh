#!/bin/bash
# usage: setup-final.sh old-commit new-commit
set -euo pipefail
repo=$PWD; work=$RUNNER_TEMP/work; mkdir -p "$work"
pin() {
  git clone --quiet https://github.com/voidmeld/luau-library-benchmarks "$work/$1"; cd "$work/$1"
  git fetch --quiet origin "$2"; git checkout --quiet "$2"; rokit install --no-trust-check; lute setup
  lute pkg install --vendor --locked; lute run tools/sync-dependencies.luau > /dev/null
  cp "$repo/trial/ui.luau" comparisons/ui-components/ui-probe.luau; grep 'compose = \|facet = ' .config.luau
}
pin old "$1"; pin latest "$2"; for i in 1 2 3; do cp -r "$work/old" "$work/a$i"; cp -r "$work/latest" "$work/b$i"; done
