# Journal memory (mem)

Long-term memory for this user lives in a daily journal managed by `mem`.

## Session start
- Run `mem last 7` before proposing work — restores recent context + open tasks.
- For one project: also `mem search <project>:`.

## While working
- `mem log "<project>: <one-line summary>"` after meaningful results.
- `mem log "<project>: decided: <choice> — <why>"` when a choice is made.
- `mem task "<project>: <self-contained one-liner>"` for new work items.
- `mem done "<distinctive words>"` when a task is finished.
- Pipe important command output with a conclusion:
  `pytest 2>&1 | mem log "<project>: tests: 3 fail, all JWT"`.

## Style
Sparse cues only — not documentation. The model already has general knowledge
in its weights. Record specifics, the WHY of decisions, tasks, and real
outputs. Prefix every line with the project name.
