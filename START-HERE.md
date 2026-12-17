# Start here: set up your computer

**You need no IT background.** This page takes you from a normal computer to ready for
[Chapter 01](chapter-01-the-machine-under-your-model). You do it once.

**Time:** about 10 minutes. **Cost:** nothing.

Go in order. After each step, compare your screen with **You should see**.

---

## 1. Get a Linux shell

Pick one. Details for each are in [setup/README.md](setup/README.md).

| Your computer | Quick start | Full guide |
|---|---|---|
| Any (browser only) | This repo → **Code → Codespaces → Create** | [codespaces.md](setup/codespaces.md) |
| Windows | `wsl --install -d Ubuntu-24.04` | [windows.md](setup/windows.md) |
| Mac | `brew install --cask multipass` then `multipass launch 24.04 --name ailab` | [mac.md](setup/mac.md) |
| Linux | Your normal terminal | [linux.md](setup/linux.md) |
| Chromebook | Settings → Developers → Linux | [chromebook.md](setup/chromebook.md) |

**VS Code** (optional): https://code.visualstudio.com. It's the only package that
goes on your computer. It connects to your Linux shell; each guide shows how.

> ⚠️ Don't install Git or Python on Windows or macOS for this course. Linux
> can't see programs installed there, so you'd still get `command not found`.

## 2. Install Git, Python and make (inside your Linux shell)

Safe to run even if you already have them:

```bash
sudo apt update && sudo apt install -y git python3 make
```

Fedora, Arch or another distro? Use the command in [setup/linux.md](setup/linux.md).
Codespaces users can skip this step.

## 3. Get the course and check your machine

```bash
git clone https://github.com/Here2ServeU/linux-for-ai-ml
cd linux-for-ai-ml && bash setup/doctor.sh
```

**You should see:** every line says `OK`.

## 4. Start Chapter 01

```bash
cd chapter-01-the-machine-under-your-model
make local                               # same as: python3 stage-1-local/make_server.py
cd ~/ai-server && cat README-FIRST.txt
```

Then follow the [Chapter 01 lab guide](chapter-01-the-machine-under-your-model/README.md).

## What you need

- A Linux shell (Ubuntu 24.04 is what we test on)
- Git, Python 3.9+ and make *inside* that Linux shell (step 2 installs them)
- VS Code is optional: every lab runs in a plain terminal
- About 1 GB free disk. Labs are scaled down on purpose (1 MB here = 1 GB on a real server)
- No GPU needed

## If you get stuck

- The doctor prints the one command that fixes each `FAIL` line. Run it, then run the doctor again.
- **Stuck for 15 minutes?** Switch to [Codespaces](setup/codespaces.md). It runs in your
  browser, and the course works the same there.
- Stuck inside a command? Press **Ctrl + C** to cancel, then type the line again.
