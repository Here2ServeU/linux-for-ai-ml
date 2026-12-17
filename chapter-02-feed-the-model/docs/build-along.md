# Build-along sheet · Chapter 02 · Feed the Model

| Field | |
|---|---|
| **Block added** | The pre-flight check · *three questions before a job starts* · disk space (`df`, `du`), permissions (`ls -l`, `chmod`, `chown`), secrets (`.env`, `chmod 600`) |
| **Where it lives** | Course map, block 2: still **file at rest**, now guarded before a run |
| **Memory hook** | Will it fit? Can it read? Is it secret? |

## You do (one action per line)

1. `make local` (or `python3 make_job.py` in `stage-1-local/`), then `cd ~/ai-job && cat README-FIRST.txt`.
2. `bash preflight.sh` → **NO-GO** with three failures.
3. **Space:** `du -sh scratch/* | sort -h` → remove `scratch/run-03-tmp`.
4. **Owner:** `ls -l datasets/train.jsonl` → `chmod 644` so the job can read it.
5. **Secret:** move the token from `configs/train.yaml` into `.env`, then `chmod 600 .env`.
6. `bash preflight.sh` → **GO**, then run `check_answers.sh`.

Write your answers in [WORKBOOK.md](../WORKBOOK.md) as you go.

## Checkpoint

The pre-flight says **GO**, `Score: 3 / 3`, and `make check` ends with **Chapter 02 checks: GREEN**.

## Stuck?

The full table is in the chapter README under **Stuck?**. The two most common:

| You see | Do this |
|---|---|
| `already exists` | You built it before: `make reset` |
| `No configs/train.yaml here` | Wrong folder: `cd ~/ai-job`, then run it again |

## Recall question (opens Chapter 03)

*A training run is about to start. What three things do you check first?* → Will it fit? Can it read? Is it secret?
