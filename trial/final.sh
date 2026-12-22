#!/bin/bash
# usage: final.sh count|ui minutes machine
repo=$PWD; work=$RUNNER_TEMP/work; end=$(( $(date +%s) + $2 * 60 )); round=0; all=(old cpy latest)
echo "MACHINE $(lscpu | sed -n 's/^Model name: *//p')"
if [ "$1" = count ]; then
  cd "$work/old"; ids=$(grep -rho '^	*id = "[a-z0-9-]*"' comparisons/ui-components/workloads | sed 's/.*"\(.*\)"/\1/' | sort -u)
  echo "WORKLOADS $ids"
  for v in old latest; do cd "$work/$v"
    for w in $ids; do for n in 1 2; do timeout -k 5 200 lute run comparisons/ui-components/ui-probe.luau "$v" "$w" alloc 5 0 || echo "FAILED alloc $v $w"; done; done
    git apply "$repo/trial/probe.patch"; cp "$repo/trial/count.luau" comparisons/ui-components/count-probe.luau
    timeout -k 5 900 lute run comparisons/ui-components/count-probe.luau "$v" $ids || echo "FAILED count $v"
  done
  exit 0
fi
turned() { local s=$(( (round + $1) % 3 )) back=$(( round / 3 % 2 )) i; for i in 0 1 2; do if ((back)); then echo "${all[$(( (s + 3 - i) % 3 ))]}"; else echo "${all[$(( (s + i) % 3 ))]}"; fi; done; }
while [ "$(date +%s)" -lt "$end" ]; do
  echo "ROUND $round"
  for w in button-feedback-50 button-native-scale-50 gamepad-grid-6x6 main-menu-cold tabs-5-5-switches toast-stream-4 stepper-segments-100 settings-17-values hud-60-frames; do for v in $(turned "$3"); do
    cd "$work/$v"; timeout -k 5 200 lute run comparisons/ui-components/ui-probe.luau "$v" "$w" time 25 "$round" || echo "FAILED $v $w"
  done; done
  round=$((round + 1))
done
