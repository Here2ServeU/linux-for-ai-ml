#!/usr/bin/env bash
# Stage 2 check for Chapter 02: builds a throwaway training job, runs the pre-flight
# (expects NO-GO), fixes all three problems, and expects GO and "Score: 3 / 3".
# It never touches your own ~/ai-job.  Run it with:  make check
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; LAB="$TMP/ai-job"
trap 'chmod -R u+rwx "$LAB" 2>/dev/null || true; python3 "$HERE/stage-1-local/make_job.py" --clean --dir "$LAB" >/dev/null 2>&1 || true; rm -rf "$TMP"' EXIT
ok() { echo "  [OK] $1"; }

python3 "$HERE/stage-1-local/make_job.py" --dir "$LAB" >/dev/null
ok "training job built"

cd "$LAB"
! bash preflight.sh > "$TMP/out.txt"
grep -q 'NO-GO: 3 check' "$TMP/out.txt"
du -sh scratch/* | sort -h | tail -1 | grep -q 'scratch/run-03-tmp'
ls -l datasets/train.jsonl | grep -q '^--w-------'
grep -rn token configs | grep -q '^configs/train.yaml:9:'
ok "pre-flight says NO-GO with all three failures"

rm -r scratch/run-03-tmp
chmod 644 datasets/train.jsonl
grep hf_token configs/train.yaml | sed 's/hf_token: /HF_TOKEN=/' > .env
sed -i '/^hf_token:/d' configs/train.yaml
bash preflight.sh > "$TMP/out.txt" || true   # still NO-GO: .env is not locked yet
grep -q 'chmod 600 .env' "$TMP/out.txt"
chmod 600 .env
bash preflight.sh > "$TMP/out.txt"
grep -q '^GO' "$TMP/out.txt"
bash check_answers.sh scratch/run-03-tmp datasets/train.jsonl configs/train.yaml > "$TMP/out.txt"
grep -q 'Score: 3 / 3' "$TMP/out.txt"
grep -q 'says GO' "$TMP/out.txt"
ok "fixed, GO, and scored 3 / 3"

cd "$HERE/stage-1-local"
python3 make_job.py --reset --dir "$LAB" >/dev/null
ok "--reset rebuilds the job"
chmod 000 "$LAB/datasets" "$LAB/scratch"
mkdir -p "$TMP/not-a-lab"
! python3 make_job.py --clean --dir "$TMP/not-a-lab" >/dev/null 2>&1
[ -d "$TMP/not-a-lab" ]
python3 make_job.py --clean --dir "$LAB" >/dev/null
[ ! -e "$LAB" ]
python3 make_job.py --clean --dir "$LAB" | grep -q 'Nothing to clean'
ok "--clean removes only the lab, even with locked folders"
echo "Chapter 02 checks: GREEN"
