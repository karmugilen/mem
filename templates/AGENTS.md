# Journal memory (mem) — latent memory cues

Shared **day-wise Markdown journal** for every project. Latent-memory design:
models already know general knowledge; store only tiny cues. Low tokens vs RAG
or chat dumps. Full protocol: see skill `mem` / `SKILL.md` if installed.

## Session start (Wake) — compressed first
- Do **not** jump straight to `mem last 7`.
- First: `mem search "[SLEEP]"` then `mem search "[DREAM]"` then `mem tasks`.
- Only if still missing detail: `mem last 7`.
- Trust `[SLEEP]` over `[DREAM]` if they conflict.
- One project: also `mem search <project>:`.

## While working
- `mem log "<project>: <one-line summary>"`
- `mem log "<project>: decided: <choice> — <why>"`
- `mem task "<project>: <self-contained one-liner>"`
- `mem done "<distinctive words>"`
- `cmd 2>&1 | mem log "<project>: <conclusion>"`

## Sleep / Dream (same daily files, prefixes only)
- Sleep (2–3×/week): `mem sleep "<project>: <stable cue>"`
- Dream (after sleep, 1–2×/week): `mem dream "<project>: <what-if>"`
- Do not treat `[DREAM]` as settled fact; promote to `[SLEEP]` only when confirmed.
- No extra folders — everything stays in `journal/YYYY-MM-DD.md`.

## Style
One line. Project prefix. Decisions need why. No essays. No secret keys.
Never invent history not in the journal or repo.
