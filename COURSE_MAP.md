# The Course Map: the house

Everything in this course happens inside one house: **a Linux server with a model living in it**.
Each chapter adds **one block** to your map. Every block has three names:

- the **picture** (what it is like in the house),
- the **plain words** (what it does), and
- the **real term** (what engineers call it, so you can search for it and say it in interviews).

```text
                     THE HOUSE  (one Linux server)

   FILE AT REST                                   PROCESS AT WORK
   ┌──────────────────────────────┐               ┌──────────────────────────────┐
   │ [01 The house map]           │               │ [03 The people at work]      │
   │  rooms, one job each:        │               │  find them, watch them,      │
   │  find it, measure it, prove  │──────────────▶│  stop them: polite first     │
   │  a copy is a copy            │               │                              │
   │                              │               └──────────────────────────────┘
   │ [02 The pre-flight check]    │
   │  Will it fit? Can it read?   │
   │  Is it secret?               │
   └──────────────────────────────┘

   First question on any broken server: file problem, or process problem?
```

| Ch | Picture | Plain words | Real term | Your proof |
|:-:|---|---|---|---|
| 01 | The house map | Every folder has one job; find what's big, broken or doubled | Filesystem tree, paths, `find`, `du`, `grep`, `sha256sum`, pipes | `Score: 3 / 3` on `~/ai-server` |
| 02 | The pre-flight check | Before a job starts: will it fit, can it read, is it secret? | Disk space (`df`, `du`), permissions (`ls -l`, `chmod`, `chown`), secrets (`.env`, `chmod 600`) | Pre-flight says **GO**, `Score: 3 / 3` |
| 03 | The people at work | A running program has a number; stop the noisy ones, keep the model up | Processes, PIDs, `ps`, `top`, `free -h`, signals, `kill`, `systemd` | `Score: 3 / 3`, `llm-serve` still up |

## Where this course leads

The house is the ground floor for the two signature tracks:

- **Python for AI/ML** writes the programs that run in this house.
- **Zero to AI/ML Systems Engineering** builds a whole platform on top of it, and adds
  Stages 3 and 4: ship to a real cloud, then harden it.
