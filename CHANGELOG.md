# Changelog

## 2026-12-17 · Course structure

The course now uses the same layout as the T2S signature tracks
(*Zero to AI/ML Systems Engineering* and *ARK Agent Platform*).

- `modules/module-N/` became `chapter-0N-<name>/`, each with `README.md`, `Makefile`,
  `stage-1-local/` (the lab scripts), `tests/` (the end-to-end check) and `docs/build-along.md`.
- New at the top: `START-HERE.md`, `COURSE_MAP.md`, `PROGRESS.md`, `GLOSSARY.md`,
  `docs/CHAPTER_TEMPLATE.md` and a `Makefile` (`make help`, `make tools`, `make check`).
- Same `make` commands in every chapter: `make local`, `make reset`, `make clean`, `make check`.
- CI now runs each chapter's `make check`, the same check a student can run.
- **Nothing to relearn:** the labs, missions and answers are unchanged. The old
  `modules/module-N/scripts` paths shown in the videos still work; they point to each
  chapter's `stage-1-local/` folder.

Already cloned the course? Run `git pull` in `~/linux-for-ai-ml`.
