# mem — daily journal as latent memory

**Sparse cues for humans and AI coding agents.**  
One markdown file per day. No database. No cloud. Python stdlib + git.

```
~/mem/journal/2026-07-10.md
~/mem/journal/2026-07-11.md
```

## The idea

An LLM already holds general knowledge in its **latent memory**.  
You only store what it **cannot** know:

- what you did
- what you decided **and why**
- what's still open
- what actually happened when you ran things

Entries are short **cues**. The model reconstructs the rest from its weights.

```text
shopapp: decided: SQLite over Postgres — single-user desktop app
```

That one line is enough. Don't write a wiki entry about SQLite.

## Install (one command)

```bash
curl -fsSL https://raw.githubusercontent.com/karmugilen/mem/main/setup.sh | bash
```

Or from a clone:

```bash
git clone https://github.com/karmugilen/mem.git
cd mem
./setup.sh
```

What `setup.sh` does:

1. Installs the `mem` CLI → `~/.local/bin/mem`
2. Creates your data home → `~/mem/journal/` (configurable)
3. `git init` there so **every write auto-commits**
4. Wires agent instructions for **Claude Code**, **Grok**, and generic `AGENTS.md`

Options:

```bash
./setup.sh --dir ~/Notes/mem     # custom data location
./setup.sh --no-agents           # CLI + journal only
./setup.sh --agents-only         # re-install instruction snippets
./setup.sh -y                    # non-interactive (also fixes PATH in shell rc if needed)
```

Requirements: `python3`, `git`, and a shell. Optional: Obsidian (open `~/mem` as a vault).

## Usage

```bash
mem log "myapp: got auth working, JWT"
mem log "myapp: decided: SQLite over Postgres — single-user desktop app"

mem task "myapp: fix JWT expiry check in auth.py"
mem tasks                       # all open tasks, any day
mem done "JWT expiry"           # check it off

pytest 2>&1 | mem log "myapp: tests: 3 fail, all JWT expiry"

mem show yesterday              # or today, or 2026-07-08
mem last 7                      # last week + open tasks — restores context
mem search decided:             # every decision ever made
mem search myapp:               # one project's full history
mem path                        # where data lives
mem edit                        # open today in $EDITOR
```

## Latent-memory rules

1. **Cues, not content.** Name the thing; the model knows the rest.
2. **Decisions always get a WHY.** Prefix `decided:` so search finds them.
3. **Tasks are self-contained.** `myapp: fix JWT expiry in auth.py`, not `fix bug`.
4. **Outputs: text is the cue, block is the evidence.** Always write a one-line conclusion when piping. Output is trimmed to 40 lines (middle cut).
5. **Prefix with project name.** Then `mem search myapp:` is that project's history.

## For AI agents

After install, agents are instructed to:

| When | Command |
|------|---------|
| Session start | `mem last 7` |
| Decision | `mem log "proj: decided: X — why"` |
| New work | `mem task "proj: …"` |
| Done | `mem done "…"` |
| Result / failure | `mem log "proj: …"` or pipe output |

Templates live in [`templates/`](templates/) (`CLAUDE.md.snippet`, `AGENTS.md`, `SKILL.md`).

## Layout after install

```text
~/.local/share/mem-tool/     # tool source (git clone)
~/.local/bin/mem             # CLI symlink
~/mem/                       # YOUR data (git repo, autocommit)
  journal/YYYY-MM-DD.md
  AGENTS.md
  README.md
  .gitignore
```

Override locations:

```bash
export MEM_HOME=~/Notes/mem          # data home
export MEM_JOURNAL=$MEM_HOME/journal # journal folder only
```

## Why not a vector DB / chat export / Notion?

| Approach | Problem |
|----------|---------|
| Dump full chat logs | Noise; models re-read walls of text |
| Vector RAG over docs | Stores general knowledge the model already has |
| Heavy apps | You stop logging |

`mem` is small enough that you'll actually keep using it. Plain markdown means the folder is already an Obsidian vault and survives any tool.

## Uninstall

```bash
rm -f ~/.local/bin/mem
rm -rf ~/.local/share/mem-tool
# optional: remove agent snippets from ~/.claude/CLAUDE.md and skills
# your journal data is YOURS — delete ~/mem only if you want that gone
```

## License

MIT — see [LICENSE](LICENSE).
