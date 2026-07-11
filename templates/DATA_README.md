# Your mem journal (latent memory cues)

This folder is your **shared memory for every project**.

```
journal/YYYY-MM-DD.md   ← one tiny Markdown file per day
```

## Latent memory (why it stays small)

Models already know general knowledge in their weights. You only store
**cues**: what you did, decisions + why, open tasks, real outputs.

- Easy for models to **read and write** (plain Markdown)
- **Day-wise** so you can follow up and summarize
- **One journal for all projects** (`projectname: ...` prefix)
- **Far fewer tokens** than RAG or pasting chat history

Managed by the `mem` CLI. Every write auto-commits to git here.

```sh
mem log "myapp: ..."
mem last 7
mem search decided:
```

Open this folder in Obsidian as a vault if you want a GUI.
