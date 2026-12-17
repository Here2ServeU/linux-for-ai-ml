# Old paths (from the videos)

The course moved to chapter folders. The videos show commands like:

```bash
cd ~/linux-for-ai-ml/modules/module-1/scripts && python3 make_server.py
```

Those still work. Each `modules/module-N/scripts` is a shortcut (a symbolic link) to the
chapter's lab scripts:

| Old path | New path |
|---|---|
| `modules/module-1/scripts` | `chapter-01-the-machine-under-your-model/stage-1-local` |
| `modules/module-2/scripts` | `chapter-02-feed-the-model/stage-1-local` |
| `modules/module-3/scripts` | `chapter-03-keep-it-alive/stage-1-local` |

The lessons themselves now live in each chapter's `README.md`.
