---
name: mem
description: Load and maintain the user's daily journal memory (mem CLI). Built on latent memory — tiny MD cues, low tokens vs RAG. Use when starting work, recalling history, logging decisions/tasks, or when asked to remember something.
---

# mem — latent-memory daily journal

One shared journal for **all** projects: day files in `$MEM_HOME/journal/`
(default `~/mem/journal/` or `%USERPROFILE%\mem\journal\`).

## Latent memory idea

The model already holds general knowledge in its **weights** (latent memory).
Journal entries are **sparse cues only** — what the user did, decided (+ why),
has open, and measured. Do not write documentation or general knowledge into
the journal. One-liners expand via latent knowledge → **few tokens** vs RAG
or pasting chat history. Day-wise order makes follow-up and summaries easy.

Example of a complete memory:

```text
shopapp: decided: SQLite over Postgres — single-user desktop app
```

## Commands

```sh
mem last 7                 # recent days + open tasks — run FIRST
mem search <term>          # decided: | project:
mem show [today|yesterday|YYYY-MM-DD]
mem log "<project>: <one-line summary>"
mem log "<project>: decided: <choice> — <why>"
mem task "<project>: <self-contained one-liner>"
mem tasks
mem done "<distinctive words>"
<command> 2>&1 | mem log "<project>: <conclusion>"
mem path
mem edit [when]
```

## Workflow

1. **Session start:** `mem last 7`
2. **During work:** log results, decisions with why, tasks; mark done
3. **Outputs worth keeping:** pipe them; conclusion is the cue, block is evidence

## Entry rules

- One line, project prefix (`shopapp: ...`)
- Tasks standalone next month
- Decisions always `decided: … — why`
- Never dump large docs into the journal (kills the token advantage)
