# Contributing

Keep `mem` small. Prefer one Python file and two setup scripts over frameworks.

## Local install from a clone

```bash
# macOS / Linux
./setup.sh --no-clone

# Windows PowerShell
.\setup.ps1 -NoClone
```

## Design constraints

- **stdlib only** for the CLI (no pip deps)
- **Cross-platform:** `bin/mem` (Python) + `setup.sh` + `setup.ps1`
- Entries stay **sparse latent-memory cues** — no features that encourage dumping docs
- Agent templates stay short; models already know git/markdown
- Prefer fewer tokens over richer storage (see CONCEPT.md)

## Tests

Manual check:

```bash
export MEM_HOME=/tmp/mem-test-$$
mkdir -p "$MEM_HOME"
./bin/mem log "test: hello"
./bin/mem task "test: do the thing"
./bin/mem last 1
./bin/mem done "do the thing"
./bin/mem search test:
```
