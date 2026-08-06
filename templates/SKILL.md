---
name: mem
description: >
  Load and maintain the user's shared daily journal (mem CLI). Built on latent
  memory — tiny Markdown cues, day-wise files, all projects in one place, far
  fewer tokens than RAG or chat dumps. Includes sleep (consolidate) and dream
  (rehearse) cycles. Use at session start, when recalling history, logging
  work/decisions/tasks, consolidating memory, summarizing weeks, or when the
  user asks to remember or track something.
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

Everything stays in the same date-wise day files. No extra folders for
sleep/dream — only line prefixes inside `YYYY-MM-DD.md`.

## 2. Session protocol (mandatory shape)

### Start of session — Wake (before planning work)

**Do not jump straight to `mem last 7`.** Load the compressed layer first;
open the raw 7-day dump only if that is not enough.

**Step 1 — consolidated layer (cheap, default):**

```sh
mem search "[SLEEP]"
mem search "[DREAM]"
mem tasks
```

If the user names a project, prefer scoped searches:

```sh
mem search "[SLEEP]"
mem search "[DREAM]"
mem search <project>:
mem tasks
```

**Step 2 — raw daily history (only if needed):**

Use when sleep/dream/tasks leave gaps (missing recent detail, unclear
timeline, user asks “what happened this week”, debugging a specific day):

```sh
mem last 7
```

**Read priority (when both layers are present):**

1. `[SLEEP]` — stable consolidated knowledge (binding)
2. `[DREAM]` — rehearsal / risks (speculative; not settled fact)
3. Open tasks
4. Raw daily logs from `mem last 7` — only the parts you still need

If `[SLEEP]` and `[DREAM]` disagree, trust `[SLEEP]` (or confirm with the user).

Use that output as ground truth. **Do not invent** prior decisions or results
that are not in the journal or the current repo.

### During work — Active logging

| Event | Command |
|-------|---------|
| Meaningful result | `mem log "<project>: <one-line summary>"` |
| Choice made | `mem log "<project>: decided: <choice> — <why>"` |
| New work discovered | `mem task "<project>: <self-contained one-liner>"` |
| Task finished | `mem done "<distinctive words>"` |
| Important command output | `cmd 2>&1 \| mem log "<project>: <conclusion>"` |

### Sleep — consolidate (NREM-style)

**Goal:** Turn fragile day-to-day cues into stable, abstract knowledge.

**When:** 2–3× per week, or end of week — not every day. Need enough raw
material to abstract well. Also run when the user asks to consolidate / sleep,
or when the last few days hold important confirmed decisions.

**How:**

1. Read recent days (`mem last 7` or since last sleep).
2. Distill only what is durable: repeated patterns → principles; related
   `decided:` lines → compact project rules; recurring task themes → status.
3. Write a few sparse `[SLEEP]` lines into **today’s** file (same journal):

```sh
mem sleep "shopapp: stick with SQLite for single-user tools"
mem sleep "auth: JWT expiry is the main failure mode"
```

**Rules for `[SLEEP]` lines:**

- Still one line, still project-prefixed after the tag.
- Abstract / confirmed — not a re-dump of the day’s raw log.
- Include WHY when it is a decision principle.
- Few lines beat many; compression is the point.

### Dream — rehearse / improve (REM-style)

**Goal:** Strengthen and stress-test knowledge; find connections and risks.

**When:** After sleep, 1–2× per week (or when the user asks to dream /
reflect). Prefer dreaming on freshly consolidated `[SLEEP]` knowledge, not on
noisy raw logs alone.

**How:**

1. Read recent `[SLEEP]` lines + key decisions.
2. Generate short what-ifs, edge cases, cross-project links, failure modes.
3. Keep only useful conclusions; write them as `[DREAM]` lines today:

```sh
mem dream "shopapp: multi-user later would force a painful Postgres migration"
mem dream "auth: JWT expiry + missing refresh tokens = high risk"
```

**Rules for `[DREAM]` lines:**

- Speculative / rehearsal — not settled policy.
- Promote a dream into `[SLEEP]` only after it holds up across days or the
  user confirms it.
- Keep them sparse; discard noise (do not log every brainstorm).

### Cadence (simple long-term rhythm)

| Phase | How often | Writes |
|-------|-----------|--------|
| Wake / log | Every session | Normal lines + tasks |
| Sleep | 2–3×/week or end of week | `[SLEEP] …` |
| Dream | After sleep, 1–2×/week | `[DREAM] …` |

Order: **sleep first, then dream**. Suggest running them when the journal is
getting dense or the user closes a substantial week of work — do not nag daily.

### When user asks “what did we do?” / weekly summary

Start compressed, then widen:

```sh
mem search "[SLEEP]"
mem search "[DREAM]"
mem tasks
mem search decided:
# if still thin or user wants the week narrative:
mem last 7
# or
mem last 30
```

Summarize **from the log only**. Prefer `[SLEEP]` for stable principles, then
`[DREAM]` risks (labeled speculative), then raw activity if loaded. Separate
facts from your suggestions.

### End of substantial session (recommended)

```sh
mem log "<project>: stopped at <state> — next <concrete step>"
```

Optionally, if enough new decisions piled up, offer sleep (do not run it
silently unless the user wants automatic consolidation).

## 3. All CLI commands

```sh
mem search "[SLEEP]"       # stable knowledge — START HERE (with dream + tasks)
mem search "[DREAM]"       # rehearsal thoughts
mem tasks                  # open work
mem last [N]               # raw last N days — only if still needed
mem show [when]            # today | yesterday | YYYY-MM-DD
mem log <text...>          # append cue to today
cmd | mem log <text...>    # cue + trimmed output block (≤40 lines)
mem sleep <text...>        # consolidate → [SLEEP] line today
mem dream <text...>        # rehearse → [DREAM] line today
mem task <text...>         # open task  (- [ ])
mem done <match...>        # check off unique matching open task
mem search <term...>       # search all day files (line match)
mem path                   # MEM_HOME / journal paths
mem edit [when]            # open day file in $EDITOR
mem help
```

```sh
mem sleep "<project>: <stable principle>"
mem dream "<project>: <rehearsal / what-if>"
# equivalent:
mem log "[SLEEP] <project>: <stable principle>"
mem log "[DREAM] <project>: <rehearsal / what-if>"
```

## 4. Entry format (strict)

### Log lines

```text
- HH:MM <project>: <sparse cue>
- HH:MM <project>: decided: <choice> — <why>
- HH:MM [SLEEP] <project>: <stable consolidated cue>
- HH:MM [DREAM] <project>: <rehearsal / what-if cue>
```

### Tasks

```text
- [ ] <project>: <action that makes sense alone next month>
- [x] <project>: <same>            # after mem done
```

### Prefix meaning

| Prefix | Meaning | Treat as |
|--------|---------|----------|
| (none) | Daily wake log | Recent activity |
| `[SLEEP]` | Consolidated / stable | Prefer over raw logs when deciding |
| `[DREAM]` | Rehearsal / speculative | Insight candidate, not settled fact |
| `- [ ]` / `- [x]` | Tasks | Work queue |

### Rules you must not break

1. **Always** start with a stable project prefix (`shopapp:`, `thesis:`, `mem:`).
2. **One line** per fact — no multi-paragraph logs.
3. **Decisions always include WHY** after `—`.
4. **Tasks are self-contained** — never `fix bug` or `continue`.
5. Prefer **numbers, paths, versions** over vague adjectives.
6. **Never** store secrets (API keys, passwords, private tokens).
7. **Never** paste general knowledge the user did not uniquely decide.
8. When piping output, the **text argument is the conclusion**; the block is evidence only.
9. **Do not** create `stable/`, `dreams/`, or extra folders — prefixes only.
10. **Do not** confuse `[DREAM]` with `[SLEEP]` — dreams are practice, sleep is durable.

### Good vs bad

| Good | Bad |
|------|-----|
| `api: decided: Redis — multi-instance deploy` | `api: decided: use Redis` (no why) |
| `api: p95 latency 42ms after cache` | `api: made it faster` |
| `api: fix JWT expiry check in auth.py` (task) | `fix tests` (task) |
| `[SLEEP] api: Redis for multi-instance — confirmed across deploys` | `[SLEEP]` dump of entire week verbatim |
| `[DREAM] api: Redis flush on deploy could wipe sessions` | Treating every dream as a final decision |
| `paper: Q3 P_e=0.5 under YeNet/Xu/SR` | full paper abstract in the log |

## 5. Multi-project & multi-week behavior

- **One journal for all projects** — do not ask for a separate memory per repo.
- Same day file may mix `shopapp:`, `thesis:`, `personal:`.
- Filter with `mem search shopapp:` when focused.
- Over weeks, day files accumulate; still load only `mem last 7` unless the user
  asks for a longer review (`mem last 30`).
- Open tasks from **any** day appear under `## Open tasks` in `mem last`.
- `[SLEEP]` lines accumulate across days; search them when you need principles
  older than one week: `mem search "[SLEEP]"`.

## 6. How to phrase common agent actions

**Restore context (compressed first)**

```sh
mem search "[SLEEP]"
mem search "[DREAM]"
mem tasks
# only if needed:
mem last 7
```

**Record a decision you and the user just made**

```sh
mem log "shopapp: decided: SQLite over Postgres — single-user desktop app"
```

**Consolidate (sleep)**

```sh
mem sleep "shopapp: stick with SQLite for single-user tools"
```

**Rehearse (dream)**

```sh
mem dream "shopapp: multi-user later → Postgres migration risk"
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
mem search "[SLEEP]"
```

## 7. Summarization template (when asked)

After `mem last N` / search:

1. **Stable principles** — from `[SLEEP]` (and confirmed `decided:`)
2. **By project** — recent wake-log bullets
3. **Open tasks** — still pending
4. **Dreams / risks** — `[DREAM]` only if relevant; label as speculative
5. **Suggested next steps** — clearly labeled as *suggestions*, not journal facts

Optionally log the summary as one cue, or as sleep if it is a true consolidation:

```sh
mem log "week: shopapp auth done; thesis multi-video still open"
mem log "[SLEEP] week: shopapp auth path stable; JWT refresh still open"
```

## 8. Mistakes to avoid

- Dumping `mem last 7` every session when `[SLEEP]`/`[DREAM]` would suffice
- Skipping memory entirely and hallucinating prior context
- Writing essays into the journal
- Logging without project prefix
- Forgetting WHY on `decided:`
- Leaving tasks open after finishing (use `mem done`)
- Using mem as a substitute for git commits or code comments
- Treating RAG/doc dumps as better memory and ignoring mem when the user has it
- Sleeping every day (too little raw material → weak abstractions)
- Dreaming before any sleep when the week is dense with new decisions
- Treating `[DREAM]` lines as binding decisions
- Creating new folders or file types for sleep/dream

## 9. If `mem` is missing

1. Tell the user the CLI is not on PATH; suggest install from
   https://github.com/karmugilen/mem (`setup.sh` / `setup.ps1`).
2. Until then, you may append the same line format to
   `$MEM_HOME/journal/YYYY-MM-DD.md` manually if that path exists.
3. Prefer fixing install over inventing a parallel note system.

## 10. One-screen cheat sheet

```text
START  →  mem search "[SLEEP]"  then  "[DREAM]"  then  mem tasks
       →  mem last 7 only if still need raw daily detail
FACT   →  mem log "proj: …"
CHOICE →  mem log "proj: decided: … — why"
TODO   →  mem task "proj: …"
DONE   →  mem done "…"
SLEEP  →  mem sleep "proj: …"         (2–3×/week, consolidate)
DREAM  →  mem dream "proj: …"         (after sleep, rehearse)
FIND   →  mem search proj:  |  decided:  |  "[SLEEP]"  |  "[DREAM]"
```

Sparse cues + your latent knowledge + day-wise MD + sleep/dream = low tokens,
durable memory, continual improvement.
