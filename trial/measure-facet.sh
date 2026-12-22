#!/bin/bash
# usage: measure-facet.sh minutes machine
work=$RUNNER_TEMP/work; end=$(( $(date +%s) + $1 * 60 )); round=0; all=(a1 b1 a2 b2 a3 b3 a4 b4 a5 b5)
echo "MACHINE $(lscpu | sed -n 's/^Model name: *//p')"
turned() { local s=$(( (round + $1) % 10 )) back=$(( round / 10 % 2 )) i; for i in 0 1 2 3 4 5 6 7 8 9; do if ((back)); then echo "${all[$(( (s + 10 - i) % 10 ))]}"; else echo "${all[$(( (s + i) % 10 ))]}"; fi; done; }
while [ "$(date +%s)" -lt "$end" ]; do
  echo "ROUND $round"
  for w in textinput-typing-storm virtual-list-scroll; do for v in $(turned "$2"); do
    cd "$work/$v"; timeout -k 5 200 lute run bench/trial_scene.luau "$w" "$v" || echo "FAILED $v $w"
  done; done
  round=$((round + 1))
done
