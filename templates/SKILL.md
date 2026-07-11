---
name: mem
description: Load and maintain the user's daily journal memory (mem CLI). Use when starting work on a project, when asked what was done before / what's pending, or when asked to remember, recall, log, or track something.
---

# mem — daily journal memory

The user keeps one journal for all projects: one markdown file per day in
`$MEM_HOME/journal/` (default `~/mem/journal/`), managed by the `mem`
command (on PATH). It stores what no model can know from its weights: what
the user did, what they decided and why, what's still open, and real command
outputs.

## The core idea

An LLM already holds general knowledge in latent memory. Journal entries are
therefore **sparse cues, not documentation**: `shopapp: decided: SQLite over
Postgres — single-user desktop app` is a complete memory, because the reader
reconstructs the whole trade-off from its weights. Never write general
knowledge into the journal; never omit the WHY of a decision — the why is
the one thing that exists nowhere else.

## Commands

```sh
mem last 7                 # recent days + all open tasks — run this FIRST
mem search <term>          # all-time history; "decided:" = decisions,
                           # "<project>:" = one project's full history
mem show [today|yesterday|YYYY-MM-DD]

mem log "<project>: <one-line summary>"
mem log "<project>: decided: <choice> — <why>"
mem task "<project>: <self-contained one-liner>"
mem tasks                  # all open tasks
mem done "<distinctive words>"

<command> 2>&1 | mem log "<project>: <conclusion>"   # output as code block
mem path                   # show MEM_HOME / journal paths
mem edit [when]            # open a day's file in $EDITOR
```

## Workflow

1. **Session start**: `mem last 7` to restore context and see open tasks.
2. **During work**: log results, decisions (with why), and new tasks as they
   appear. Mark tasks done when finished.
3. **Command output worth keeping**: pipe it in; always write a one-line
   conclusion as the entry text — the text is the cue, the block is evidence.

## Entry rules

- One line per entry, prefixed with the project name (`shopapp: ...`).
- Tasks must make sense standalone: `shopapp: fix JWT expiry in auth.py`,
  not `fix bug`.
- Decisions always carry the WHY, prefixed `decided:`.
- Plain markdown — the data folder opens directly as an Obsidian vault.
