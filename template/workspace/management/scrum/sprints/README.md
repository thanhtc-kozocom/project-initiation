# Sprints — {{PROJECT_NAME}}

One **folder per sprint** — the fully self-contained home for everything about that sprint.
`planning.md` is the sprint planning doc (goal, capacity, committed plan, and outcome); the
live board lives in the external tracker. Each sprint is separated; the "current sprint" is
simply the highest-numbered folder.

## Convention

```
sprints/
├── _TEMPLATE/            # copy this for a new sprint (new-sprint.sh does it for you)
│   ├── planning.md       # the sprint plan: goal, capacity, committed items, sprint
│   │                     #   risks, impediments, scope changes, and outcome
│   ├── burndown.md       # points remaining by day (updated daily via /sprint-health)
│   ├── review.md         # demo notes + stakeholder feedback
│   └── retrospective.md  # what went well / didn't + improvement actions
├── sprint-01/
├── sprint-02/
└── ...
```

Everything about a sprint lives in its folder — there is no shared `scrum/sprint-backlog.md`.
`planning.md` is the single working doc (plan + board + outcome). The "current sprint" is the
highest-numbered `sprint-NN/` folder.

Folders are zero-padded (`sprint-01`, `sprint-02`, …) so they sort correctly.

## Create the next sprint

```bash
cd management/scrum/sprints
./new-sprint.sh 3 --start 2026-07-14 --end 2026-07-25
# -> creates sprint-03/ from _TEMPLATE with the number and dates filled in
```

Dates are optional. Or use the `/new-sprint` command, which also fills the goal and
committed items from the current backlog.

## Sprint history

`index.md` is an auto-generated table of every sprint (goal, dates, committed/completed
points, goal met?). `new-sprint.sh` refreshes it automatically; regenerate anytime with:

```bash
./sprint-index.sh
```

Refresh it after a sprint ends (once `sprint.md`'s outcome is filled) so the history stays
current — a good final step in `/sprint-review`.

## Where sprint docs live vs. project docs

- **Sprint retro / review** → in the sprint folder (here). These are sprint-scoped.
- **Project- or phase-level** retros/lessons → `management/retrospectives/` (`pm-project-closure`).
- **Velocity across sprints** → `../velocity-and-metrics.md` (update each sprint end).
