#!/bin/bash
# usage: setup.sh ui|compose old-commit new-commit compose-fix facet-head facet-branch
set -euo pipefail
repo=$PWD; work=$RUNNER_TEMP/work; mkdir -p "$work"; kind=$1; old=$2; new=$3; fix=$4; head=$5; branch=$6
git clone --quiet https://github.com/voidmeld/compose "$work/compose"; git -C "$work/compose" checkout --quiet "$fix"
grep -o '"[0-9.]*"' "$work/compose/src/core/version.luau"
pin() { # variant benchmark-commit [facet-commit]
  git clone --quiet https://github.com/voidmeld/luau-library-benchmarks "$work/$1"; cd "$work/$1"
  git fetch --quiet origin "$2"; git checkout --quiet "$2"; rokit install --no-trust-check; lute setup
  if [ -n "${3:-}" ]; then
    was=$(sed -n 's|.*\.lpm/facet@\([0-9a-f]*\)".*|\1|p' .config.luau); sed -i "s|$was|$3|g" pkg.luau .config.luau; lute pkg install --vendor
    for d in .lpm/compose@*; do rm -rf "${d:?}/src"; cp -r "$work/compose/src" "$d/src"; done
  else lute pkg install --vendor --locked; fi
  lute run tools/sync-dependencies.luau > /dev/null; lute run tools/check-packages.luau
  cp "$repo/trial/ui.luau" comparisons/ui-components/ui-probe.luau; grep 'compose = \|facet = ' .config.luau
}
key() { sed -n "s|.*compose = \"\./\(.*\)\",|\1|p" "$1/.config.luau"; }
pin old "$old"; cp -r "$work/old" "$work/cpy"; diff -rq "$work/old" "$work/cpy" && echo "control is identical"
if [ "$kind" = ui ]; then
  pin head "$new" "$head"; pin demand "$new" "$branch"
else
  pin new "$new"; cp -r "$work/new" "$work/direct"; cd "$work/direct"; rm comparisons/ui-components/ui-probe.luau
  cp "$repo/trial/sources.luau" comparisons/; cp "$repo/trial/upstream.luau" comparisons/scene-composition/harness/; cp "$repo/trial/direct.luau" comparisons/scene-composition/
  for v in old cpy new; do cp -r "$work/$v/$(key "$work/$v")" ".lpm/compose@$v"; done
  cp -r .lpm/compose@new .lpm/compose@fix; rm -rf .lpm/compose@fix/src; cp -r "$work/compose/src" .lpm/compose@fix/src
  diff -rq .lpm/compose@new/src .lpm/compose@fix/src || true
fi
