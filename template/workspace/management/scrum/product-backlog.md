# Product Backlog — {{PROJECT_NAME}}

The single, prioritized, ordered list of everything the product might need. The Product
Owner owns the order. Top = highest priority = refined and Ready; items lower down can be
coarse. Refine the top continuously (`/refine-backlog`).

## How to read this
- **Priority order = row order.** Top row is next.
- **User story format:** *As a `<role>`, I want `<goal>` so that `<benefit>`.*
- **Estimate:** story points (see `estimation-guide.md`). `?` = not yet estimated.
- **Ready?:** meets `definition-of-ready.md` → eligible for a sprint.
- **Status:** New → Refined → Ready → In Sprint → Done.

## Epics (large themes; break into stories)

| Epic ID | Epic                         | Goal / value                    | Status      |
| ------- | ---------------------------- | ------------------------------- | ----------- |
| E-1     | <epic name>                  | <why it matters>                | In progress |
| E-2     | <epic name>                  | <why it matters>                | Planned     |

## Backlog items (ordered — top is next)

| ID    | User story                                                        | Epic | Points | Ready? | Status  | Notes / acceptance link |
| ----- | ---------------------------------------------------------------- | ---- | ------ | ------ | ------- | ----------------------- |
| US-1  | As a `<role>`, I want `<goal>` so that `<benefit>`.              | E-1  | 3      | ✅     | Ready   | AC below                |
| US-2  | As a `<role>`, I want `<goal>` so that `<benefit>`.              | E-1  | 5      | ✅     | Ready   |                         |
| US-3  | As a `<role>`, I want `<goal>` so that `<benefit>`.              | E-2  | ?      | ❌     | Refined | needs estimate          |
| US-4  | <rough idea — refine later>                                       | E-2  | ?      | ❌     | New     |                         |

## Acceptance criteria (for Ready items)

**US-1**
- [ ] Given `<context>`, when `<action>`, then `<outcome>`.
- [ ] `<edge case / validation>`
- [ ] Meets `definition-of-done.md`.

**US-2**
- [ ] Given `<context>`, when `<action>`, then `<outcome>`.

## Notes
- Bugs and tech debt also live here (prefix `BUG-` / `TECH-`) and compete for priority.
- Anything not Ready must not be pulled into a sprint — refine it first.
