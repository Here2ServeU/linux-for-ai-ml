# Glossary

Every new word in the course, in plain language. The chapter where it first matters is in brackets.

## The big ideas

| Word | Plain words |
|---|---|
| **Linux** | The operating system most servers run, including the ones that train and serve AI models. |
| **Shell / terminal** | The window where you type commands instead of clicking. |
| **Command** | One instruction: a program, its flags, and what it acts on. `ls -lh models` = program `ls`, flags `-lh`, argument `models`. [01] |
| **File at rest** | Something stored on disk: a model, a dataset, a config, a log. [01] |
| **Process at work** | A program that is running right now, like a model server. [03] |
| **Model file** | The trained model saved on disk. Its size is roughly parameters × bytes per parameter (8B × 2 bytes ≈ 16 GB). [01] |

## Chapter 01 · The house map

| Word | Plain words |
|---|---|
| **`/` (root)** | The top of the folder tree. Every file on the machine lives somewhere under it. |
| **Path** | The address of a file. **Absolute** starts at `/` (`/home/you/ai-server`); **relative** starts where you are (`ai-server`). |
| **`~` (home)** | Your own folder, for example `/home/ubuntu`. |
| **`pwd`, `ls`, `cd`** | Where am I? What's here? Walk into a folder. |
| **`du` / `df`** | How big is this folder? / How much disk is left? |
| **`find`** | Search for files by name, size or age. |
| **`grep`** | Search inside files for a word, like `ERROR`. `-r` searches folders, `-n` shows line numbers. |
| **Pipe (`\|`)** | Send one command's output into the next: `du -ah \| sort -rh \| head -3`. |
| **`sha256sum`** | A file's fingerprint. Same fingerprint = same bytes = a true duplicate. |
| **`rm`** | Delete. No undo, no trash can. Measure, prove, then delete. |

## Chapter 02 · The pre-flight check

| Word | Plain words |
|---|---|
| **Pre-flight** | The check you run before a training job starts: Will it fit? Can it read? Is it secret? |
| **Permissions (`rwx`)** | Who may **r**ead, **w**rite or e**x**ecute a file: the owner, the group, everyone else. `ls -l` shows them. |
| **`chmod` / `chown`** | Change a file's permissions / change its owner. `chmod 644` = owner reads and writes, others read. |
| **Secret** | A password, API key or token. Never in configs, never in Git. |
| **Environment variable** | A value the shell hands to a program, like `HF_TOKEN`. Secrets live here, not in code. |
| **`.env`** | A file that holds environment variables. Lock it with `chmod 600` so only you can read it. |

## Chapter 03 · The people at work

| Word | Plain words |
|---|---|
| **Process** | A running program. |
| **PID** | A process's ID number. Check it before you stop anything. |
| **`ps`, `top` / `htop`** | List processes / watch them live, sorted by CPU or memory. |
| **`free -h`** | How much memory is used and free. |
| **`nvidia-smi`** | The same idea for the GPU, on machines that have one. |
| **Signal** | A message to a process. `kill` sends a polite stop (SIGTERM); Ctrl-C sends SIGINT; `kill -9` forces it (SIGKILL). |
| **`systemd` / `systemctl`** | The service manager on real servers: starts a service, watches it, restarts it on failure. |
| **`journalctl`** | Reads a service's logs. |

## Course words

| Word | Plain words |
|---|---|
| **Stage 1 · Do the lab** | Build the lab and solve it yourself, on your laptop. |
| **Stage 2 · Check it** | `make check` solves a throwaway copy end to end and must end GREEN. |
| **`make`** | Runs a named shortcut from a chapter's `Makefile`. The shortcut, not the lesson. |
| **Doctor** | `setup/doctor.sh`: checks your machine is ready. Every line should say OK. |
