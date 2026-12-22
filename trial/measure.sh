#!/bin/bash
# usage: measure.sh ui|compose minutes machine
work=$RUNNER_TEMP/work; end=$(( $(date +%s) + $2 * 60 )); machine=$3; round=0
echo "MACHINE $(lscpu | sed -n 's/^Model name: *//p')"
all=(old cpy head demand)
turned() { local s=$(( (round + machine) % 4 )) back=$(( round / 4 % 2 )) i; for i in 0 1 2 3; do if ((back)); then echo "${all[$(( (s + 4 - i) % 4 ))]}"; else echo "${all[$(( (s + i) % 4 ))]}"; fi; done; }
ui="stepper-segments-100 settings-17-values virtual-scroll-2000 leaderboard-100"
scene="derived-fan-in-1000 derived-chain-100 update-batched form-validation rows-update-every-10th"
while [ "$(date +%s)" -lt "$end" ]; do
  echo "ROUND $round"
  if [ "$1" = ui ]; then
    for w in $ui; do for v in $(turned); do cd "$work/$v"
      timeout -k 5 200 lute run comparisons/ui-components/ui-probe.luau "$v" "$w" time 25 "$round" || echo "FAILED $v $w"
      ((round == 0)) && { timeout -k 5 200 lute run comparisons/ui-components/ui-probe.luau "$v" "$w" alloc 5 0 || echo "FAILED alloc $v $w"; }
    done; done
  else
    cd "$work/direct"
    for w in $scene; do
      timeout -k 5 400 lute run comparisons/scene-composition/direct.luau "$w" time 25 $((round + machine)) none compose-old,compose-cpy,compose-new,compose-fix || echo "FAILED $w"
      ((round == 0)) && { timeout -k 5 400 lute run comparisons/scene-composition/direct.luau "$w" alloc 5 0 none compose-old,compose-cpy,compose-new,compose-fix || echo "FAILED alloc $w"; }
    done
  fi
  round=$((round + 1))
done
