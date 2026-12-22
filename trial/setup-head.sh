#!/bin/bash
# usage: setup-head.sh benchmark-commit kind facet-head
set -euo pipefail
repo=$PWD; work=$RUNNER_TEMP/work; mkdir -p "$work"
pin() { # label facet compose
  git clone --quiet https://github.com/voidmeld/luau-library-benchmarks "$work/$1"; cd "$work/$1"
  git fetch --quiet origin "$base"; git checkout --quiet "$base"; rokit install --no-trust-check; lute setup
  f=$(sed -n 's|.*\.lpm/facet@\([0-9a-f]*\)".*|\1|p' .config.luau); c=$(sed -n 's|.*\.lpm/compose@\([0-9a-f]*\)".*|\1|p' .config.luau)
  sed -i "s|$f|$2|g; s|$c|$3|g" pkg.luau .config.luau; lute pkg install --vendor; lute run tools/check-packages.luau
  lute run tools/sync-dependencies.luau > /dev/null
  cp "$repo/trial/ui.luau" comparisons/ui-components/ui-probe.luau; cp "$repo/trial/probes.luau" comparisons/ui-components/workloads/trial-probes.luau
  sed -i 's|^		require "@self/native-motion",|&\n		require "@self/trial-probes",|' comparisons/ui-components/workloads/init.luau; grep -c trial-probes comparisons/ui-components/workloads/init.luau
  grep 'compose = \|facet = \|verify = ' .config.luau
}
base=$1
pin old e3d2ea29a10c99e6c6a52a3df9d31dc93e7f7690 1621d12813d6f78ab6d1e483099d14a3523e513d
pin latest "$3" 1c81978d288ffecbb4ca1bbfaef31abffc3c0067
if [ "$2" = count ]; then pin earlier c301cf8dfd75994dded8d33dff6bdde0646513a9 1c81978d288ffecbb4ca1bbfaef31abffc3c0067
else for i in 1 2 3; do cp -r "$work/old" "$work/a$i"; cp -r "$work/latest" "$work/b$i"; done; fi
for v in old latest; do cd "$work/$v"; for w in trial-text-lines-mount trial-text-lines-write trial-text-lines-resize trial-press-pop trial-slider-arrows trial-slider-range trial-pager; do lute run comparisons/ui-components/ui-probe.luau "$v" $w time 2 0 | cut -c1-200; done; done
