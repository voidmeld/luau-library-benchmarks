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
  for w in button-feedback-50 button-native-scale-50 gamepad-grid-6x6 main-menu-cold tabs-5-5-switches toast-stream-4 stepper-segments-100 settings-17-values hud-60-frames inventory-500 mixed-scroll-300; do for v in $(turned "$3"); do
    cd "$work/$v"; timeout -k 5 200 lute run comparisons/ui-components/ui-probe.luau "$v" "$w" time 15 "$round" || echo "FAILED $v $w"
  done; done
  round=$((round + 1))
done
