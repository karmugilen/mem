---
name: mem
description: >
  Load and maintain the user's shared daily journal (mem CLI). Built on latent
  memory — tiny Markdown cues, day-wise files, all projects in one place, far
  fewer tokens than RAG or chat dumps. Use at session start, when recalling
  history, logging work/decisions/tasks, summarizing weeks, or when the user
  asks to remember or track something.
---

# mem — agent skill (latent-memory journal)

You must treat `mem` as the user’s **long-term memory across all projects and
sessions**. It is not optional documentation; it is how work continues without
re-deriving context.

## 0. Latent memory (why entries stay tiny)

- Your **weights** already hold general knowledge (languages, libraries, patterns).
- The journal stores **only** what weights cannot know: the user’s acts, choices
  (+ why), open tasks, measured results, paths, and dates.
- Format is plain Markdown one-liners so you **read and write without mistakes**.
- Day-wise files + shared journal → easy follow-up and summaries over weeks.
- **Token rule:** never dump docs, file contents, or tutorials into `mem log`.
  Cues only. Large dumps destroy the advantage over RAG/chat history.

**Complete memory example:**

```text
shopapp: decided: SQLite over Postgres — single-user desktop app
```

That is enough. Do not explain what SQLite is.

## 1. Where data lives

| | Default |
|--|---------|
| Data home | `$MEM_HOME` or `~/mem` (Windows: `%USERPROFILE%\mem`) |
| Day files | `$MEM_HOME/journal/YYYY-MM-DD.md` |
| CLI | `mem` on PATH (`mem path` prints locations) |

Legacy: if `~/jornalAndLog` exists, the CLI may use that automatically.

## 2. Session protocol (mandatory shape)

### Start of session (before planning work)

```sh
mem last 7
```

If the user names a project, also:

```sh
mem search <project>:
```

Use that output as ground truth. **Do not invent** prior decisions or results
that are not in the journal or the current repo.

### During work

| Event | Command |
|-------|---------|
| Meaningful result | `mem log "<project>: <one-line summary>"` |
| Choice made | `mem log "<project>: decided: <choice> — <why>"` |
| New work discovered | `mem task "<project>: <self-contained one-liner>"` |
| Task finished | `mem done "<distinctive words>"` |
| Important command output | `cmd 2>&1 \| mem log "<project>: <conclusion>"` |

### When user asks “what did we do?” / weekly summary

```sh
mem last 7
# or
mem last 30
mem tasks
mem search decided:
```

Summarize **from the log only**. Group by project. List open tasks. Separate
facts from your suggestions.

### End of substantial session (recommended)

```sh
mem log "<project>: stopped at <state> — next <concrete step>"
```

## 3. All CLI commands

```sh
mem last [N]               # last N days + open tasks (default 7) — START HERE
mem show [when]            # today | yesterday | YYYY-MM-DD
mem log <text...>          # append cue to today
cmd | mem log <text...>    # cue + trimmed output block (≤40 lines)
mem task <text...>         # open task  (- [ ])
mem tasks                  # list all open tasks
mem done <match...>        # check off unique matching open task
mem search <term...>       # search all day files (line match)
mem path                   # MEM_HOME / journal paths
mem edit [when]            # open day file in $EDITOR
mem help
```

## 4. Entry format (strict)

### Log lines

```text
- HH:MM <project>: <sparse cue>
- HH:MM <project>: decided: <choice> — <why>
```

### Tasks

```text
- [ ] <project>: <action that makes sense alone next month>
- [x] <project>: <same>            # after mem done
```

### Rules you must not break

1. **Always** start with a stable project prefix (`shopapp:`, `thesis:`, `mem:`).
2. **One line** per fact — no multi-paragraph logs.
3. **Decisions always include WHY** after `—`.
4. **Tasks are self-contained** — never `fix bug` or `continue`.
5. Prefer **numbers, paths, versions** over vague adjectives.
6. **Never** store secrets (API keys, passwords, private tokens).
7. **Never** paste general knowledge the user did not uniquely decide.
8. When piping output, the **text argument is the conclusion**; the block is evidence only.

### Good vs bad

| Good | Bad |
|------|-----|
| `api: decided: Redis — multi-instance deploy` | `api: decided: use Redis` (no why) |
| `api: p95 latency 42ms after cache` | `api: made it faster` |
| `api: fix JWT expiry check in auth.py` (task) | `fix tests` (task) |
| `paper: Q3 P_e=0.5 under YeNet/Xu/SR` | full paper abstract in the log |

## 5. Multi-project & multi-week behavior

- **One journal for all projects** — do not ask for a separate memory per repo.
- Same day file may mix `shopapp:`, `thesis:`, `personal:`.
- Filter with `mem search shopapp:` when focused.
- Over weeks, day files accumulate; still load only `mem last 7` unless the user
  asks for a longer review (`mem last 30`).
- Open tasks from **any** day appear under `## Open tasks` in `mem last`.

## 6. How to phrase common agent actions

**Restore context**

```sh
mem last 7
```

**Record a decision you and the user just made**

```sh
mem log "shopapp: decided: SQLite over Postgres — single-user desktop app"
```

**Create follow-up work**

```sh
mem task "shopapp: add integration test for expired JWT in auth.py"
```

**Close work**

```sh
mem done "expired JWT"
```

**Keep a failing test run**

```sh
pytest 2>&1 | mem log "shopapp: tests: 3 fail, all JWT expiry"
```

**Project history**

```sh
mem search shopapp:
mem search decided:
```

## 7. Summarization template (when asked)

After `mem last N` / search:

1. **By project** — bullets of what happened  
2. **Decisions** — choice + why  
3. **Open tasks** — still pending  
4. **Risks / blockers** — only if present in the log  
5. **Suggested next steps** — clearly labeled as *suggestions*, not journal facts  

Optionally log the summary as one cue:

```sh
mem log "week: shopapp auth done; thesis multi-video still open"
```

## 8. Mistakes to avoid

- Skipping `mem last 7` and hallucinating prior context  
- Writing essays into the journal  
- Logging without project prefix  
- Forgetting WHY on `decided:`  
- Leaving tasks open after finishing (use `mem done`)  
- Using mem as a substitute for git commits or code comments  
- Treating RAG/doc dumps as better memory and ignoring mem when the user has it  

## 9. If `mem` is missing

1. Tell the user the CLI is not on PATH; suggest install from  
   https://github.com/karmugilen/mem (`setup.sh` / `setup.ps1`).  
2. Until then, you may append the same line format to  
   `$MEM_HOME/journal/YYYY-MM-DD.md` manually if that path exists.  
3. Prefer fixing install over inventing a parallel note system.

## 10. One-screen cheat sheet

```text
START  →  mem last 7
FACT   →  mem log "proj: …"
CHOICE →  mem log "proj: decided: … — why"
TODO   →  mem task "proj: …"
DONE   →  mem done "…"
FIND   →  mem search proj:   |  mem search decided:
```

Sparse cues + your latent knowledge + day-wise MD = low tokens, high continuity.
