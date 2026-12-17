# Chapter Template

Every chapter uses the same layout and the same stages, so you always know where you are
and what comes next. It matches the T2S signature tracks.

## Folder layout

```text
chapter-NN-name/
  README.md          The lesson and lab guide: core idea, memory hook, sections, the lab
                     step by step with "You should see", exercises and a self-check.
  Makefile           One command per step (see below).
  stage-1-local/     The lab scripts. Run free on your laptop.
  tests/e2e.sh       Stage 2: solves a throwaway copy of the lab end to end.
  docs/
    build-along.md   One page: block added, you-do steps, checkpoint, stuck cards, recall question.
```

## Make commands (the same in every chapter)

| Command | What it does | Cost |
|---|---|---|
| `make help` | Lists the commands | Free |
| `make tools` | Runs the course doctor | Free |
| `make local` | Stage 1: builds the lab in your home folder | Free |
| `make reset` | Stage 1: rebuilds it fresh, to practise again | Free |
| `make clean` | Stage 1: removes the lab (and stops its processes) | Free |
| `make check` | Stage 2: solves a throwaway copy end to end; must end GREEN | Free |

`make check` never touches your own lab, and CI runs the same command on every change.

## The rules every chapter follows

- **Show the real command first.** `make` repeats what the README taught; it never replaces it.
- **One idea per section,** and one lab that scores you at the end.
- **Measure, prove, then change.** Nothing gets deleted or killed before the README proves it's safe.
- **Clean up.** Every lab has `make clean`, and it only removes what the lab built.
