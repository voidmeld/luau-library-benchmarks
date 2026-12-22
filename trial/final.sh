#!/bin/bash
# usage: final.sh count|ui minutes machine
repo=$PWD; work=$RUNNER_TEMP/work; end=$(( $(date +%s) + $2 * 60 )); round=0; all=(a1 b1 a2 b2 a3 b3)
echo "MACHINE $(lscpu | sed -n 's/^Model name: *//p')"
if [ "$1" = count ]; then
  cd "$work/old"; ids=$(grep -rho '^	*id = "[a-z0-9-]*"' comparisons/ui-components/workloads | sed 's/.*"\(.*\)"/\1/' | grep -v '^name$\|^score$\|-$' | sort -u; echo inventory-500)
  echo "WORKLOADS $ids"
  for v in old latest; do cd "$work/$v"
    for w in $ids; do for n in 1 2; do timeout -k 5 200 lute run comparisons/ui-components/ui-probe.luau "$v" "$w" alloc 5 0 || echo "FAILED alloc $v $w"; done; done
    git apply "$repo/trial/probe.patch"; cp "$repo/trial/count.luau" comparisons/ui-components/count-probe.luau
    timeout -k 5 900 lute run comparisons/ui-components/count-probe.luau "$v" $ids || echo "FAILED count $v"
  done
  exit 0
fi
turned() { local s=$(( (round + $1) % 6 )) back=$(( round / 6 % 2 )) i; for i in 0 1 2 3 4 5; do if ((back)); then echo "${all[$(( (s + 6 - i) % 6 ))]}"; else echo "${all[$(( (s + i) % 6 ))]}"; fi; done; }
while [ "$(date +%s)" -lt "$end" ]; do
  echo "ROUND $round"
  for w in localized-text-swap-50 text-size-preference-50 theme-swap-200 hud-composition-step-down phone-rotation-hub shop-filter-200 text-input-200 virtual-scroll-2000 leaderboard-100 world-markers-50 chat-append-250 card-collection-60 radial-8-cycles navigation-5-6-cycles tile-transfer-10 input-type-switch-20 drag-reorder-100 modal-on-modal heavy-screen-20-cycles; do for v in $(turned "$3"); do
    cd "$work/$v"; timeout -k 5 200 lute run comparisons/ui-components/ui-probe.luau "$v" "$w" time 9 "$round" || echo "FAILED $v $w"
  done; done
  round=$((round + 1))
done
