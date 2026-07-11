# Journal memory (mem) — latent memory cues

Long-term memory is a **shared, day-wise Markdown journal** for every project.
It uses the **latent memory** idea: models already know general knowledge;
we only store tiny cues (actions, decisions + why, tasks, real numbers).
That keeps **token use far lower than RAG or chat dumps**, and the format is
simple enough that models rarely write it wrong.

## Session start
- Run `mem last 7` before proposing work.
- For one project: also `mem search <project>:`.

## While working
- `mem log "<project>: <one-line summary>"`
- `mem log "<project>: decided: <choice> — <why>"`
- `mem task "<project>: <self-contained one-liner>"`
- `mem done "<distinctive words>"`
- Pipe important output with a conclusion:
  `pytest 2>&1 | mem log "<project>: tests: 3 fail, all JWT"`

## Style
One line each. Project prefix always. No essays, no re-teaching the model
what tools are. Markdown only — easy to read, easy to write, easy to summarize.
