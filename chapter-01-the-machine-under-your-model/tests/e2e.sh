#!/usr/bin/env bash
# Stage 2 check for Chapter 01: builds a throwaway copy of the lab, solves all three
# missions the way the README shows, and expects "Score: 3 / 3".
# It never touches your own ~/ai-server.  Run it with:  make check
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; LAB="$TMP/ai-server"
trap 'python3 "$HERE/stage-1-local/make_server.py" --clean --dir "$LAB" >/dev/null 2>&1 || true; rm -rf "$TMP"' EXIT
step() { echo "  [..] $1"; }
ok()   { echo "  [OK] $1"; }

step "build a practice server"
python3 "$HERE/stage-1-local/make_server.py" --dir "$LAB" >/dev/null
ok "server built"

cd "$LAB"
du -sh * | sort -h | tail -1 | grep -q 'models'
grep -rn ERROR logs | grep -q 'logs/server.log:6:.*models/llama3-8b'
grep -n model_path configs/*.yaml | grep -q 'serve.yaml:3:.*llama3-8b'
[ "$(find models -name '*.safetensors' -exec sha256sum {} + | awk '{print $1}' | sort | uniq -d | wc -l)" = 1 ]
ok "the three missions match the README"

sed -i 's/llama3-8b/llama-3-8b/' configs/serve.yaml
rm -r models/old
bash check_answers.sh models configs/serve.yaml models/old/llama-3-8b-backup/model.safetensors > "$TMP/out.txt"
grep -q 'Score: 3 / 3' "$TMP/out.txt"
ok "fixed and scored 3 / 3"

cd "$HERE/stage-1-local"
python3 make_server.py --reset --dir "$LAB" >/dev/null
ok "--reset rebuilds the server"
mkdir -p "$TMP/not-a-lab"
! python3 make_server.py --clean --dir "$TMP/not-a-lab" >/dev/null 2>&1
[ -d "$TMP/not-a-lab" ]
python3 make_server.py --clean --dir "$LAB" >/dev/null
[ ! -e "$LAB" ]
python3 make_server.py --clean --dir "$LAB" | grep -q 'Nothing to clean'
ok "--clean removes only the lab"
echo "Chapter 01 checks: GREEN"
