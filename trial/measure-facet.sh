#!/bin/bash
# usage: measure-facet.sh minutes machine
work=$RUNNER_TEMP/work; end=$(( $(date +%s) + $1 * 60 )); round=0; all=(old cpy latest demand)
echo "MACHINE $(lscpu | sed -n 's/^Model name: *//p')"
turned() { local s=$(( (round + $1) % 4 )) back=$(( round / 4 % 2 )) i; for i in 0 1 2 3; do if ((back)); then echo "${all[$(( (s + 4 - i) % 4 ))]}"; else echo "${all[$(( (s + i) % 4 ))]}"; fi; done; }
while [ "$(date +%s)" -lt "$end" ]; do
  echo "ROUND $round"
  for w in virtual-list-scroll settings-churn textinput-typing-storm native-scroll-drag; do for v in $(turned "$2"); do
    cd "$work/$v"; timeout -k 5 200 lute run bench/trial_scene.luau "$w" "$v" || echo "FAILED $v $w"
  done; done
  round=$((round + 1))
done
