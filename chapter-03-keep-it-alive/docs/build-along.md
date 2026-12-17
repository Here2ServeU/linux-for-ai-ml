# Build-along sheet · Chapter 03 · Keep It Alive

| Field | |
|---|---|
| **Block added** | The running model · *a program at work, with a number* · processes and PIDs (`ps`, `top`, `free -h`, `kill`, signals, `systemd`) |
| **Where it lives** | Course map, block 3: **process at work** |
| **Memory hook** | Find it, watch it, stop it: polite first. |

## You do (one action per line)

1. `make local` (or `python3 make_lab.py` in `stage-1-local/`), then `cd ~/ai-lab && cat README-FIRST.txt`.
2. **CPU:** `ps aux --sort=-%cpu | head -5` → find the busy program.
3. **Memory:** `ps aux --sort=-%mem | head -5` → find the memory hog.
4. **Server:** `pgrep llm-serve` → note the model server's PID. Don't stop it.
5. `kill` each hog politely. Read its log. Use `kill -9` only if it ignores you.
6. Run `check_answers.sh` with both program names and the `llm-serve` PID.

## Checkpoint

`Score: 3 / 3` with the model server still up, and `make check` ends with **Chapter 03 checks: GREEN**.
Then `make clean` stops every lab process.

## Stuck?

| You see | Do this |
|---|---|
| `make check` says your own lab is running | `make clean` first, then `make check` |
| A program ignores `kill` | Read its log first, then escalate with `kill -9` and check the PID before you press Enter |

## Recall question (course review)

*A model server is slow. What do you do, in order?* → Find the busy process, check memory, read its log, `kill` politely, `kill -9` only if it ignores you.
