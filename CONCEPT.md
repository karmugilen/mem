# Latent memory concept (why `mem` is tiny on purpose)

## What “latent memory” means here

A large language model’s **latent memory** is everything already inside its
trained weights: languages, APIs, algorithms, common trade-offs, how
Markdown works, how tests fail, what “JWT” and “SQLite” are.

That knowledge is **already paid for**. Putting it into a “memory file”
again is pure waste — extra tokens every session, more chance of
contradiction, and more surface area for the model to get confused.

**External memory should only hold what latent memory cannot know:**

- *your* projects and their names  
- *your* decisions and the real why  
- *your* open tasks  
- *your* measured results (PSNR 40.1, 3 tests failed, path to a file)  
- *what happened on which day*

`mem` is that external layer: a **minimal, day-ordered, shared markdown
journal**.

## Why Markdown files

Models are trained on oceans of Markdown. They:

- **write** bullets and checkboxes with almost no instruction  
- **read** dated notes without a special parser  
- **summarize** a week of one-liners cheaply  

A custom binary store, a heavy JSON schema, or a vector DB adds failure
modes. Tiny `.md` files do not.

## Smallest useful dataset

Each line is a **cue**, not an article:

```text
- 14:20 shopapp: decided: SQLite over Postgres — single-user desktop app
- [ ] shopapp: fix JWT expiry in auth.py
```

When a model sees that later, latent memory reconstructs:

- what SQLite vs Postgres usually means  
- what JWT expiry bugs look like  
- how you might fix them  

You did not store any of that. You stored **only the pointer**.

## Shared memory for all projects

One journal for everything:

```text
shopapp: ...
paper: ...
phone: ...
```

Benefits:

- one `mem last 7` restores **your whole working life**, not one repo  
- cross-project decisions stay visible  
- no “which memory DB is this project using?”  

Filter with search: `mem search shopapp:`.

## Day-wise order

```text
journal/2026-07-10.md
journal/2026-07-11.md
journal/2026-07-12.md
```

Chronology is how humans and models follow a story:

- what did we do?  
- what is still open?  
- what changed after that decision?  

Summaries become easy: load a few days, not a random RAG grab-bag.

## Token budget vs RAG and chat dumps

| Memory style | Typical load into context | Problem |
|--------------|---------------------------|---------|
| Full chat history | thousands–tens of thousands of tokens | noise, cost, lost focus |
| RAG over docs/chats | several chunks every turn | retrieves *general* text the model already knows; still costs tokens |
| Big personal wiki | pages of prose | re-teaches latent knowledge; hard to keep current |
| **Latent cues (`mem`)** | ~one screen of one-liners for a week | model expands cues from weights |

**Goal:** minimize *external* tokens while maximizing *usable* recall.

That only works if entries stay short. The moment the journal becomes a
second Wikipedia, you have left the latent-memory design.

## Rules that keep the model honest

1. One line per fact.  
2. Project prefix always.  
3. `decided: choice — why` for choices (why is non-latent).  
4. Tasks readable alone next month.  
5. Prefer a path + number over a paragraph.

If an agent starts writing essays into `mem log`, stop it — that burns the
token advantage.

## Mental model (one picture)

```text
┌─────────────────────────────────────┐
│  Model latent memory (weights)      │
│  languages, tools, common knowledge │
└─────────────────┬───────────────────┘
                  │ expands cues
                  ▼
┌─────────────────────────────────────┐
│  mem journal (tiny MD, day-wise)    │
│  your acts · decisions+why · tasks  │
│  shared across ALL projects         │
└─────────────────────────────────────┘
```

You are not building a second brain that competes with the model.  
You are building a **cue sheet** the model is already good at reading.

## Sleep and dream (consolidate + rehearse)

Raw daily lines are **fast memory** — great for capture, fragile for long-term
use if you always reload a full week. `mem` keeps consolidation inside the
same day files with two prefixes (no new folders):

| Prefix | Role | Cadence |
|--------|------|---------|
| `[SLEEP]` | Abstract durable principles from recent days | 2–3×/week |
| `[DREAM]` | Rehearse what-ifs / risks on that knowledge | after sleep |

```text
mem sleep "shopapp: stick with SQLite for single-user tools"
mem dream "shopapp: multi-user later → Postgres migration risk"
```

**Wake load (cheap → deep):** search `[SLEEP]`, then `[DREAM]`, then tasks;
open `mem last 7` only when the compressed layer is not enough. That is how
the journal stays latent-memory sized as months of days accumulate.
