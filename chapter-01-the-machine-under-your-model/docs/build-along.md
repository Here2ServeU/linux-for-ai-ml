# Build-along sheet · Chapter 01 · The Machine Under Your Model

| Field | |
|---|---|
| **Block added** | The house map · *every folder has one job* · the Linux filesystem (`/`, paths, `find`, `du`, `grep`, `sha256sum`) |
| **Where it lives** | Course map, block 1: **file at rest** |
| **Memory hook** | File at rest. Process at work. |

## You do (one action per line)

1. `bash setup/doctor.sh` until every line says `OK`.
2. `make local` (or `python3 make_server.py` in `stage-1-local/`), then `cd ~/ai-server && cat README-FIRST.txt`.
3. **Disk:** `du -sh * | sort -h` → `models` is the biggest.
4. **Startup:** `grep -rn ERROR logs` and `grep -n model_path configs/*.yaml` → `llama3-8b` should be `llama-3-8b`.
5. **Duplicate:** `find models -name '*.safetensors' -exec sha256sum {} +` → two lines share one fingerprint.
6. Fix the path, prove the copy, delete it, then run `check_answers.sh`.

## Checkpoint

`Score: 3 / 3` on your own lab, and `make check` ends with **Chapter 01 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| `already exists` | You built it before: `make reset` |
| `cd ~/ai-server`: `No such file or directory` | Not built yet: `make local` |
| Not sure a file is a copy | Don't delete yet. `sha256sum` both files: same fingerprint = same bytes. `rm` has no undo. |

## Recall question (opens Chapter 02)

*A model server won't start. What's your very first question?* → File problem, or process problem?
