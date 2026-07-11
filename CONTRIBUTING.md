# Contributing

Keep `mem` small. Prefer one Python file and a setup script over frameworks.

## Local install from a clone

```bash
./setup.sh --no-clone
mem help
```

## Design constraints

- **stdlib only** for the CLI (no pip deps)
- Entries stay **sparse cues** — don't add features that encourage dumping docs
- Agent templates should stay short; models already know git/markdown

## Tests

There is no test suite by design for v1. Manual check:

```bash
export MEM_HOME=/tmp/mem-test-$$
mkdir -p "$MEM_HOME"
./bin/mem log "test: hello"
./bin/mem task "test: do the thing"
./bin/mem last 1
./bin/mem done "do the thing"
./bin/mem search test:
```
