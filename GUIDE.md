# User guide — understand, implement, and use `mem` for your own work

This guide is for **you**: a developer, researcher, student, or anyone who
works with AI coding agents and wants a memory that stays small, shared, and
honest across weeks of real projects.

If you only need the idea: read [CONCEPT.md](CONCEPT.md).  
If you only need install: see [README.md](README.md).  
If you are an **AI agent**: follow [templates/SKILL.md](templates/SKILL.md).

---

## 1. What you get

| Piece | Purpose |
|-------|---------|
| `mem` CLI | Log, task, search, restore last N days |
| `~/mem/journal/YYYY-MM-DD.md` | One Markdown file per day (your data) |
| Git autocommit | Every write is snapshotted locally |
| Agent skill / AGENTS.md | AI tools load the same rules you use |
| Day-wise + project prefix | All projects share one brain |

Nothing is uploaded. Nothing requires an account. Data is plain files you own.

---

## 2. Mental model (keep this)

```text
Model already knows the world     →  latent memory (weights)
You store only YOUR facts         →  tiny Markdown cues
One journal for every project     →  shared memory
One file per calendar day         →  easy follow-up & summaries
```

**Good line (cue):**

```text
shopapp: decided: ship without dark mode — need user feedback first
```

**Bad line (waste):**

```text
shopapp: Dark mode is a UI theme where colors are inverted. CSS variables
can implement it. Many apps use prefers-color-scheme...
```

The second teaches the model what it already knows and burns tokens every time
you load the journal.

---

## 3. Install (your machine)

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/karmugilen/mem/main/setup.sh | bash
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/karmugilen/mem/main/setup.ps1 | iex
```

### Check it worked

```bash
mem path          # where data lives
mem help          # all commands
mem log "mem: first entry — hello latent memory"
mem last 1
```

Open the data folder in **Obsidian** as a vault if you want a GUI. The CLI
still works the same.

---

## 4. Every command (with when to use it)

| Command | When you use it | Example |
|---------|-----------------|---------|
| `mem log "..."` | Something meaningful happened | `mem log "api: rate limit fixed at 100/min"` |
| `mem log "… decided: … — …"` | You chose something; always write **why** | `mem log "api: decided: Redis over in-memory — multi-instance deploy"` |
| `mem task "..."` | Work item still open | `mem task "api: add integration test for 429"` |
| `mem tasks` | See everything still open | |
| `mem done "words"` | Finished a task (unique match) | `mem done "integration test for 429"` |
| `mem last 7` | Raw week dump — **only if sleep/dream/tasks are not enough** | |
| `mem sleep "..."` | End of week / 2–3× week — consolidate stable knowledge | `mem sleep "api: Redis for multi-instance — confirmed"` |
| `mem dream "..."` | After sleep — rehearse risks / what-ifs | `mem dream "api: Redis flush on deploy could wipe sessions"` |
| `mem search "[SLEEP]"` | **Start of AI session** — stable knowledge first | |
| `mem search "[DREAM]"` | Load rehearsal thoughts (speculative) | |
| `mem last 30` | Monthly review / write a summary | |
| `mem show today` | Only today | also `yesterday` or `2026-07-10` |
| `mem search shopapp:` | One project’s whole history | |
| `mem search decided:` | Every decision you ever logged | |
| `mem path` | Forgot where files are | |
| `mem edit` | Hand-edit today’s file in `$EDITOR` | |
| `cmd \| mem log "…"` | Keep real output as evidence | `pytest 2>&1 \| mem log "api: 2 fails left"` |

### Piping output (cue + evidence)

```bash
pytest 2>&1 | mem log "shopapp: tests: 3 fail, all JWT expiry"
```

- The **sentence** is what the model reads first (the cue).  
- The **code block** is optional evidence (trimmed to 40 lines).  
Always write the conclusion yourself — never pipe without a message.

---

## 5. Entry format (so models never get lost)

### Pattern

```text
- HH:MM project: what happened
- HH:MM project: decided: choice — why
- [ ] project: task that still makes sense alone
- [x] project: finished task
```

### Rules you (and agents) follow

1. **Project prefix first** — `shopapp:`, `thesis:`, `home:`, `mem:`  
2. **One fact per line**  
3. **Decisions need WHY** — without why, future-you cannot trust the line  
4. **Tasks are self-contained** — not `fix bug`, but `shopapp: fix JWT expiry in auth.py`  
5. **Numbers and paths** beat adjectives — `PSNR 40.1`, `~/proj/out.png`  
6. **No essays** — if it needs a wiki page, link the path; don’t paste the wiki  

### Naming projects

Pick short, stable names:

| Use | Avoid |
|-----|--------|
| `shopapp` | `the shop thing` |
| `pqc-paper` | `research` (too vague if you have many) |
| `personal` | changing nicknames every week |

Same name forever → `mem search shopapp:` stays useful for years.

---

## 6. How to use this for **your own** purpose

`mem` is not only for coding. Same format works for anything you do with or without AI.

### A. Software project (solo or with agents)

```bash
mem log "shopapp: scaffold FastAPI + SQLite"
mem log "shopapp: decided: SQLite — single user, no ops"
mem task "shopapp: write login tests"
# ... days later ...
mem last 7
mem search shopapp:
```

### B. Research / thesis / paper

```bash
mem log "thesis: Q3@1bpp PSNR 40.1 BER~0 on Foreman"
mem log "thesis: decided: claim security only for M2+Q3 — L5 detected by XuNet"
mem task "thesis: multi-video mean±std on ≥8 CIF covers"
mem search decided:
```

### C. Learning a stack

```bash
mem log "rust: finished ownership chapter — still weak on lifetimes"
mem task "rust: redo lifetime exercises 3–5"
mem log "rust: decided: start with cli tool not async web — smaller surface"
```

### D. Job search / applications

```bash
mem log "jobs: applied Acme SWE — referred by R."
mem log "jobs: decided: skip unpaid take-home >4h — time budget"
mem task "jobs: follow up Acme next Friday"
```

### E. Personal ops (machines, phones, home)

```bash
mem log "phone: rolled back CMF1 to NOS 3.2 build 250925"
mem log "system: decided: mount dirty NTFS with ntfs3 force — Windows hibernate bit"
```

### F. Multi-project weeks (the normal case)

You do **not** need one journal per repo. One day file mixes everything:

```text
- 09:00 shopapp: merged PR #12
- 11:30 thesis: steganalysis export script works
- 15:00 personal: renewed domain
- [ ] thesis: fill table T3
- [ ] shopapp: deploy staging
```

`mem last 7` shows your real life. Filter with `mem search thesis:` when focused.

---

## 7. Living with it over **weeks** (real rhythm)

### Day 0 — install and seed

```bash
# after setup
mem log "mem: installed on this machine"
mem log "work: current focus — <your main project one-liner>"
mem task "work: <the next concrete thing you will do>"
```

Optional: tell your AI tool “use mem; start with `[SLEEP]`/`[DREAM]` searches,
not a full week dump”
(setup already installs skill snippets when possible).

### Every work session (with an AI agent)

1. Agent or you: **`mem search "[SLEEP]"` → `"[DREAM]"` → `mem tasks`**  
   (use **`mem last 7`** only if that compressed layer is not enough)  
2. Work  
3. Log decisions and results as they happen (don’t batch at midnight if you forget)  
4. Add tasks when you discover work; **`mem done`** when finished  
5. End of session (optional): one line `mem log "proj: stopped at X — next is Y"`

### End of week (human, ~10 minutes) — sleep then dream

```bash
mem last 7
mem tasks
mem search decided:
mem sleep "week: <stable principles distilled from the week>"
mem dream "week: <main risk / what-if to watch>"
```

Or a short human summary:

```bash
mem log "week: shopapp auth done; thesis still needs multi-video; 2 open tasks"
```

### End of month

```bash
mem last 30
mem search decided:
```

You can paste `mem last 30` into an AI chat and ask:  
“Summarize progress by project; list open risks; don’t invent facts not in the log.”

### After many weeks — what you have

```text
journal/
  2026-07-01.md
  2026-07-02.md
  ...
  2026-08-15.md
```

- Chronology = story of your work  
- `decided:` lines = decision log  
- Open tasks = backlog that never lived only in chat  
- Still tiny files → still cheap to load  

That is the point of day-wise latent cues over a long period.

---

## 8. Working with AI models (so they help correctly)

### What setup installs for agents

| File | Role |
|------|------|
| `templates/SKILL.md` → Claude/Grok skill dirs | Full agent protocol |
| `templates/CLAUDE.md.snippet` | Appended to global Claude instructions |
| `templates/AGENTS.md` → `~/mem/AGENTS.md` | Generic agents / other tools |

### What you should tell a new chat (if skill missing)

> Use my `mem` journal. Start with `mem search "[SLEEP]"`, then `"[DREAM]"`,
> then `mem tasks`. Use `mem last 7` only if still needed. Log with
> `project: decided: X — why`. Keep entries to one line. Never dump docs into mem.

### What good agents do

- Start with `[SLEEP]` → `[DREAM]` → tasks (not a raw week dump every time)
- Prefer `mem search proj:` over guessing history
- Log decisions with why
- Create self-contained tasks
- Mark tasks done
- Keep logs sparse
- Sleep/dream at end of week when there is enough to consolidate

### What bad agents do (stop them)

- Paste entire files into `mem log`
- Create tasks like `fix it`
- Log without a project prefix
- Skip the why on decisions
- Re-explain general knowledge into the journal
- Dump `mem last 7` every session when sleep/dream would suffice
- Treat `[DREAM]` as binding decisions

---

## 9. Implement / adopt in **your** environment

### Default paths

| OS | Data home | CLI |
|----|-----------|-----|
| Linux / macOS | `~/mem` | `~/.local/bin/mem` |
| Windows | `%USERPROFILE%\mem` | `%USERPROFILE%\.local\bin\mem.cmd` |

### Custom data directory

```bash
# Unix
./setup.sh --dir ~/Notes/mem
export MEM_HOME=~/Notes/mem   # if not default

# Windows PowerShell
.\setup.ps1 -DataDir "$env:USERPROFILE\Notes\mem"
```

### Use without “install” (portable)

```bash
git clone https://github.com/karmugilen/mem.git
export MEM_HOME=/path/to/your-data
python3 mem/bin/mem log "test: portable run"
```

### Team / lab (optional pattern)

- **Personal journal** stays private (`~/mem`) — default design.  
- For a **shared project log**, set a shared `MEM_HOME` on a synced folder
  (Nextcloud, git repo, network drive) and agree on project prefixes.  
- Do **not** commit secrets; treat the journal like notes.

### Obsidian

Open `MEM_HOME` as a vault. Daily notes already match the daily-note pattern.
You can still use `mem` CLI for tasks and search.

### Multiple machines

1. Put `MEM_HOME` in a private git remote or sync tool, **or**  
2. Rely on the built-in local git in `MEM_HOME` and `git remote add` yourself.

```bash
cd ~/mem
git remote add backup git@github.com:YOU/mem-journal-private.git
git push -u backup main   # only if you want cloud backup of YOUR journal
```

Never push a journal full of secrets to a **public** repo.

---

## 10. Recipes (copy-paste)

### Start-of-day

```bash
mem last 3
mem tasks
```

### After a design choice

```bash
mem log "proj: decided: <choice> — <why in few words>"
```

### After a benchmark / experiment

```bash
mem log "proj: Q3@1bpp PSNR 40.1 BER 1e-4 — best security of three ops"
```

### Capture a failure

```bash
npm test 2>&1 | mem log "proj: tests: 2 fail in checkout"
```

### Weekly review with AI

```bash
mem last 7 > /tmp/week.txt
# attach /tmp/week.txt or paste; ask for summary by project + next actions
```

### Find an old decision

```bash
mem search decided:
mem search "SQLite"
```

---

## 11. Troubleshooting

| Problem | Fix |
|---------|-----|
| `mem: command not found` | Open a **new** terminal; ensure `~/.local/bin` (or Windows shim dir) is on PATH |
| Empty journal | `mem log "mem: first line"` then `mem last 1` |
| `mem done` matches many tasks | Use more distinctive words |
| Wrong data folder | `mem path` then set `MEM_HOME` |
| Python missing on Windows | Install from python.org with “Add to PATH” |
| Agents ignore journal | Install skill: `./setup.sh --agents-only` or paste SKILL rules into system prompt |

---

## 12. What is in this repository (map)

```text
mem/
  README.md           # concept + install (all OS)
  CONCEPT.md          # latent memory deep dive
  GUIDE.md            # this file — use & adopt over weeks
  setup.sh            # macOS / Linux installer
  setup.ps1           # Windows installer
  bin/mem             # CLI (Python, stdlib only)
  bin/mem.cmd         # Windows launcher
  templates/
    SKILL.md          # full skill for AI agents
    AGENTS.md         # short agent rules
    CLAUDE.md.snippet # global Claude instructions
    DATA_README.md    # lands inside your data home
  examples/
    sample-day.md     # one day
    sample-week/      # several days — how it looks after a week
  LICENSE             # MIT
```

---

## 13. Privacy & safety

- Journal may contain paths, emails, token *names*, failure output — treat as **private**.  
- Autocommit is **local git** unless you add a remote.  
- Don’t `mem log` passwords, API keys, or private keys.  
- Piped output is trimmed but can still contain secrets — review before logging.

---

## 14. Minimal cheat sheet

```bash
mem search "[SLEEP]"                       # stable knowledge first
mem search "[DREAM]"                       # rehearsal (speculative)
mem tasks                                  # open work
mem last 7                                 # raw week — only if needed
mem log "proj: did X"                      # fact
mem log "proj: decided: Y — why"           # decision
mem sleep "proj: stable principle"         # consolidate
mem dream "proj: what-if / risk"           # rehearse
mem task "proj: do Z in file.py"           # open work
mem done "do Z"                            # close work
mem search proj:                           # project history
mem search decided:                        # decision log
```

**Remember:** tiny cues + model latent knowledge + day-wise files + sleep/dream  
= memory you can run for weeks without drowning in tokens.
