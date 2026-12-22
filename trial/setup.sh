#!/bin/bash
# usage: setup.sh old-commit new-commit
set -euo pipefail
repo=$PWD; work=$RUNNER_TEMP/work; mkdir -p "$work"
pin() {
  git clone --quiet https://github.com/voidmeld/luau-library-benchmarks "$work/$1"; cd "$work/$1"
  git fetch --quiet origin "$2"; git checkout --quiet "$2"; rokit install --no-trust-check; lute setup
  lute pkg install --vendor --locked; lute run tools/sync-dependencies.luau > /dev/null
  cp "$repo/trial/ui.luau" comparisons/ui-components/ui-probe.luau; grep 'compose = \|facet = ' .config.luau
}
pin old "$1"; pin new "$2"
cp -r "$work/old" "$work/cpy"; cp -r "$work/old" "$work/pad"
key() { sed -n "s|.*compose = \"\./\(.*\)\",|\1|p" "$1/.config.luau"; }
python3 "$repo/trial/pad.py" "$work/pad/$(key "$work/pad")/src/core/init.luau" 100
cp -r "$work/new" "$work/direct"; cd "$work/direct"; rm comparisons/ui-components/ui-probe.luau
cp "$repo/trial/sources.luau" comparisons/; cp "$repo/trial/upstream.luau" comparisons/scene-composition/harness/; cp "$repo/trial/direct.luau" comparisons/scene-composition/
for v in old cpy new; do cp -r "$work/$v/$(key "$work/$v")" ".lpm/compose@$v"; done; cp -r "$work/pad/$(key "$work/pad")" .lpm/compose@fix
diff -rq "$work/old" "$work/cpy" && echo "control is identical"
