# Journal memory (mem) — latent memory cues

Shared **day-wise Markdown journal** for every project. Latent-memory design:
models already know general knowledge; store only tiny cues. Low tokens vs RAG
or chat dumps. Full protocol: see skill `mem` / `SKILL.md` if installed.

## Session start
- `mem last 7` before proposing work.
- One project: also `mem search <project>:`.

## While working
- `mem log "<project>: <one-line summary>"`
- `mem log "<project>: decided: <choice> — <why>"`
- `mem task "<project>: <self-contained one-liner>"`
- `mem done "<distinctive words>"`
- `cmd 2>&1 | mem log "<project>: <conclusion>"`

## Style
One line. Project prefix. Decisions need why. No essays. No secret keys.
Never invent history not in the journal or repo.
