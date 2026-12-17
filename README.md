# Linux for AI/ML Systems

**Every model is a file on a Linux machine. Learn to read the machine.**

A hands-on course by **Emmanuel Naweji** · Transformed 2 Succeed (T2S).
For beginners and working pros who build, train or serve AI models and want to
stop being scared of the server underneath.

📚 **Part of the T2S course library at [transformed2succeed.com/membership](https://www.transformed2succeed.com/membership).**
Subscribe once and get access to **all** T2S courses.

Everything here is written in plain, everyday language. If a smart
12-year-old couldn't follow it, we wrote it wrong.

---

## The one picture to keep in your head

**A Linux server is a house, and your model lives in it.**

| In the house | On the server |
|---|---|
| The house | One Linux machine (your laptop's Linux, a cloud server, a GPU box) |
| The rooms, one job each | Folders from `/`: `/home`, `/etc`, `/var/log`, `/dev`, `/proc` |
| Things stored in the rooms | **Files at rest**: models, datasets, configs, logs |
| People working in the house | **Processes at work**: the model server, the data loader |
| The check before a big job | The pre-flight: Will it fit? Can it read? Is it secret? |

> File at rest. Process at work.
> First question on any broken server: **file problem, or process problem?**

## The three promises

By the end of the course you can keep three promises on any server you've never seen:

1. **I can find it.** Measure the disk, find the model, read the logs, spot the duplicate.
2. **I can feed it.** Before a training job starts, prove it will fit, can read its data, and keeps its secrets out of the configs.
3. **I can keep it alive.** Find the process that is slowing the server, stop it safely, and keep the model server up.

## The journey (3 chapters)

Each chapter adds **one block** to the [course map](COURSE_MAP.md). Tick it off in [PROGRESS.md](PROGRESS.md).

| Ch | Chapter | You'll be able to | Status |
|:-:|---|---|:-:|
| 01 | [The Machine Under Your Model](chapter-01-the-machine-under-your-model) | Walk onto a server you've never seen and find 3 problems | ✅ Ready |
| 02 | [Feed the Model](chapter-02-feed-the-model) | Run a disk, permissions and secrets pre-flight before a training job | ✅ Ready |
| 03 | [Keep It Alive](chapter-03-keep-it-alive) | Find, watch and stop the processes that serve your model | ✅ Ready |

Each chapter is ~45 minutes: short sections, one idea each, and a lab that
scores you at the end. The videos and slides call them **Module 1, 2 and 3**.

### Every chapter, the same two stages

| Stage | Question | Where | Cost |
|---|---|---|---|
| **1. Do the lab** | Can I solve it myself? | Your laptop | Free |
| **2. Check it** | Does the whole lab work, end to end? | Your laptop | Free |

Every chapter has the same layout (see the [chapter template](docs/CHAPTER_TEMPLATE.md)) and
the same `make` commands: `make local`, `make reset`, `make clean`, `make check`.
**`make` is the shortcut, not the lesson.** Each README shows the real commands first.
Type them by hand once, then let `make` repeat them.

This is a foundations course, so everything runs free on your laptop. Stages 3 and 4
(ship it to a real cloud, then harden it) begin in *Zero to AI/ML Systems Engineering*,
Chapter 07.

## Prerequisites

No IT experience needed. Watch the setup video for your computer first:

| Your computer | Video | Length |
|---|---|---|
| Mac | [How to Install Git, Python and Visual Studio Code on Mac](https://www.youtube.com/watch?v=8ZIiXg4XOY0) | about 16 min |
| Windows | [How to Install Git, Python and Visual Studio Code on Windows](https://www.youtube.com/watch?v=f091sbQSv7I) | about 28 min |

For this course, only VS Code goes on your computer; Git and Python go inside your Linux
shell. [START-HERE.md](START-HERE.md) shows you how, step by step.

## Start here

**New to the terminal?** Begin with [START-HERE.md](START-HERE.md). It gets you a Linux
shell on any computer and runs the course health check. Then open
[Chapter 01](chapter-01-the-machine-under-your-model).

Keep the [GLOSSARY](GLOSSARY.md) open in a second tab, and the
[cheat sheet](docs/cheatsheet.md) for every command in the course on one page.

## How to read this repo

```
linux-for-ai-ml/
├── START-HERE.md       # set up your computer, once
├── COURSE_MAP.md       # the house: every block, its picture, its real name
├── PROGRESS.md         # tick each block as it turns green
├── GLOSSARY.md         # every new word, in plain language
├── CHANGELOG.md        # what changed, and when
├── Makefile            # make help · make tools · make check (all chapters)
├── setup/              # doctor.sh + how to get Linux on any computer
├── chapter-01-the-machine-under-your-model/
│   ├── README.md       # the lesson and the lab guide
│   ├── Makefile        # make local · reset · clean · check
│   ├── stage-1-local/  # the lab scripts you run
│   ├── tests/          # Stage 2: the end-to-end check
│   └── docs/           # build-along sheet
├── chapter-02-feed-the-model/   # same layout + WORKBOOK.md + slides/
├── chapter-03-keep-it-alive/    # same layout
├── docs/               # chapter template + cheat sheet
├── modules/            # old paths from the videos; they point to the chapters
├── .devcontainer/      # one-click Codespaces setup
└── .github/workflows/  # CI: runs every chapter's make check on Ubuntu 24.04
```

## Share your win

Finished Chapter 01 with **3 / 3**? Post it:

> *The 4-question server checkup: `pwd` · `du -sh * | sort -h` · `grep -rn ERROR logs` · `sha256sum`.
> I ran it on a server I'd never seen and found 3 problems. Try it.*

## Get every course

This repo is one course in the **Transformed 2 Succeed (T2S)** membership.
Subscribe at **[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)** to get:

- Full access to **all** T2S courses, not just this one
- New chapters and courses as they're released

👉 **[Subscribe for access to all courses](https://www.transformed2succeed.com/membership)**

## License

Code: MIT. Course text and slides: © Emmanuel Naweji. See [LICENSE](LICENSE).
