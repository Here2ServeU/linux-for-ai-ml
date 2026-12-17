#!/usr/bin/env bash
# Stage 2 check for Chapter 03: starts a throwaway lab, finds the CPU and memory hogs,
# stops them politely (then with -9 when one ignores you), keeps llm-serve up,
# and expects "Score: 3 / 3".  Run it with:  make check
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if pgrep -x 'llm-serve|data-loader|cache-warmer' >/dev/null; then
  echo "  [STOP] Your own Chapter 03 lab is running. Run 'make clean' first, then 'make check'."
  exit 1
fi
TMP="$(mktemp -d)"; LAB="$TMP/ai-lab"
trap 'python3 "$HERE/stage-1-local/make_lab.py" --clean --dir "$LAB" >/dev/null 2>&1 || true; rm -rf "$TMP"' EXIT
ok() { echo "  [OK] $1"; }

python3 "$HERE/stage-1-local/make_lab.py" --dir "$LAB" >/dev/null
sleep 2
cd "$LAB"
ps aux --sort=-%cpu | sed -n 2p | grep -q 'bin/data-loader'
ps aux --sort=-%mem | sed -n 2p | grep -q 'bin/cache-warmer'
[ "$(pgrep -x llm-serve | wc -l)" = 1 ]
ok "the three missions match the README"

kill "$(pgrep -x data-loader)"
kill "$(pgrep -x cache-warmer)"
sleep 1
! pgrep -x data-loader >/dev/null
pgrep -x cache-warmer >/dev/null
grep -q 'ignoring it' logs/cache-warmer.log
kill -9 "$(pgrep -x cache-warmer)"
sleep 1
bash check_answers.sh data-loader cache-warmer "$(pgrep -x llm-serve)" > "$TMP/out.txt"
grep -q 'Score: 3 / 3' "$TMP/out.txt"
grep -q 'without taking the model down' "$TMP/out.txt"
ok "polite kill, then escalate, and scored 3 / 3"

kill "$(pgrep -x llm-serve)"; sleep 1
bash check_answers.sh data-loader cache-warmer 1 > "$TMP/out.txt" || true
grep -q 'llm-serve is DOWN' "$TMP/out.txt"
ok "the grader notices a stopped model server"

cd "$HERE/stage-1-local"
python3 make_lab.py --reset --dir "$LAB" >/dev/null
[ "$(pgrep -x 'llm-serve|data-loader|cache-warmer' | wc -l)" = 3 ]
mkdir -p "$TMP/not-a-lab"
! python3 make_lab.py --clean --dir "$TMP/not-a-lab" >/dev/null 2>&1
[ -d "$TMP/not-a-lab" ]
python3 make_lab.py --clean --dir "$LAB" >/dev/null
sleep 1
! pgrep -x 'llm-serve|data-loader|cache-warmer' >/dev/null
[ ! -e "$LAB" ]
python3 make_lab.py --clean --dir "$LAB" | grep -q 'Nothing to clean'
ok "--reset and --clean stop only lab processes"
echo "Chapter 03 checks: GREEN"
