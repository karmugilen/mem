# Your mem journal (latent memory cues)

This folder is your **shared memory for every project**.

```
journal/YYYY-MM-DD.md   ← one tiny Markdown file per day
```

## Latent memory (why it stays small)

Models already know general knowledge in their weights. You only store
**cues**: what you did, decisions + why, open tasks, real outputs.

- Easy for models to **read and write** (plain Markdown)
- **Day-wise** so you can follow up and summarize over weeks
- **One journal for all projects** (`projectname: ...` prefix)
- **Far fewer tokens** than RAG or pasting chat history

## Sleep / Dream (same daily files)

- `[SLEEP]` — consolidated stable knowledge (run ~2–3×/week)
- `[DREAM]` — rehearsal / what-ifs (after sleep)
- No extra folders — just prefixes inside `YYYY-MM-DD.md`

```sh
mem sleep "myapp: stick with SQLite for single-user"
mem dream "myapp: multi-user later → migration risk"
```

**Wake:** search `[SLEEP]` then `[DREAM]` then tasks; use `mem last 7` only if needed.

## Commands

```sh
mem log "myapp: ..."
mem sleep "myapp: ..."
mem dream "myapp: ..."
mem search "[SLEEP]"
mem tasks
mem last 7          # only when compressed layer is not enough
```

## Learn more

- Full how-to for humans (your own purposes, weekly rhythm):  
  https://github.com/karmugilen/mem/blob/main/GUIDE.md
- Latent memory concept:  
  https://github.com/karmugilen/mem/blob/main/CONCEPT.md
- Agent skill (for AI tools):  
  https://github.com/karmugilen/mem/blob/main/templates/SKILL.md

Open this folder in Obsidian as a vault if you want a GUI.  
Managed by the `mem` CLI; every write auto-commits to git here.
