#!/usr/bin/env bash
#
# Generate role skills (Claude Code SKILL.md capabilities) for Development, QC, and PM.
#
# Usage:
#   ./create-skills.sh [target-workspace-dir] [--role all|dev|qc|pm|ops|ba|sec|ux|doc]
#
# Examples:
#   ./create-skills.sh                                  # populate the template (default)
#   ./create-skills.sh ~/Projects/acme-workspace       # install into an existing workspace
#   ./create-skills.sh ~/Projects/acme-workspace --role qc
#
# Skills are written to <target>/.claude/skills/<name>/SKILL.md and are model-invoked
# (Claude picks them by their `description`). Names are role-prefixed:
#   dev-  development      qc-   quality/testing     pm-   project management
#   ops-  devops/release   ba-   business analysis   sec-  security
#   ux-   ux/design        doc-  documentation
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_TARGET="$SCRIPT_DIR/template/workspace"

# --- parse args ---------------------------------------------------------------
TARGET="" ; ROLE="all"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --role) ROLE="${2:-all}"; shift 2 ;;
    --role=*) ROLE="${1#*=}"; shift ;;
    -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//' | sed '1d'; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; exit 1 ;;
    *) TARGET="$1"; shift ;;
  esac
done
TARGET="${TARGET:-$DEFAULT_TARGET}"

case "$ROLE" in
  all|dev|qc|pm|ops|ba|sec|ux|doc) ;;
  *) echo "Error: --role must be all|dev|qc|pm|ops|ba|sec|ux|doc." >&2; exit 1 ;;
esac
[[ -d "$TARGET" ]] || { echo "Error: target not found: $TARGET" >&2; exit 1; }

SKILLS_DIR="$TARGET/.claude/skills"
mkdir -p "$SKILLS_DIR"

want() { [[ "$ROLE" == "all" || "$ROLE" == "$1" ]]; }
COUNT=0

# make_skill <name> <description>   (body on stdin)
# Creates the standard skill structure:
#   <name>/SKILL.md + references/ scripts/ templates/ assets/ (each kept with .gitkeep)
make_skill() {
  local name="$1" desc="$2"
  local base="$SKILLS_DIR/$name" sub
  mkdir -p "$base"
  for sub in references scripts templates assets; do
    mkdir -p "$base/$sub"
    [[ -e "$base/$sub/.gitkeep" ]] || : > "$base/$sub/.gitkeep"
  done
  { printf -- "---\nname: %s\ndescription: %s\n---\n\n" "$name" "$desc"; cat; } \
    > "$base/SKILL.md"
  COUNT=$((COUNT + 1))
  echo "  + $name"
}

echo "Generating skills into: $SKILLS_DIR  (role: $ROLE)"

# ══════════════════════════════════════════════════════════════════════════════
# DEVELOPMENT
# ══════════════════════════════════════════════════════════════════════════════
if want dev; then

make_skill dev-implement-story \
"Use when implementing a user story or feature end-to-end in a code repo (backend/ or frontend/): turning acceptance criteria into working, tested code that meets the Definition of Done." <<'EOF'
# Implement a user story

1. Read the story + acceptance criteria in `management/scrum/product-backlog.md`, and the
   gates in `management/scrum/definition-of-ready.md` / `definition-of-done.md`.
2. Check `management/docs/api-contract.md` — if the change touches the FE/BE interface,
   update the contract FIRST, then implement to it.
3. Detect the stack from the repo (package.json / pom.xml / go.mod / etc.) and follow its
   existing conventions — match the surrounding code, don't introduce a new style.
4. Implement the smallest slice that satisfies the acceptance criteria.
5. Add/adjust tests (see `dev-write-tests`). Run tests + lint; make them green.
6. Self-review against the Definition of Done before calling it done.
7. Prepare the change for review with `dev-open-pr`.

Keep product/scope decisions out of code — record those in `management/decisions/`.
EOF

make_skill dev-code-review \
"Use when reviewing a code change, diff, or pull request for correctness, security, tests, and adherence to conventions before merge." <<'EOF'
# Code review

Review the diff (not the whole repo) across these dimensions, most important first:
1. **Correctness** — does it do what the story/AC requires? Edge cases, error handling,
   off-by-one, null/empty, concurrency.
2. **Security** — input validation, authz/authn, injection, secrets in code, unsafe deps.
3. **Tests** — are new paths covered? Do tests actually assert behavior, not just run?
4. **Contract** — if FE/BE interface changed, is `management/docs/api-contract.md` updated?
5. **Clarity & conventions** — naming, structure, matches surrounding code, no dead code.
6. **Performance** — obvious N+1s, needless allocations, blocking calls.

Output: findings grouped by severity (blocker / should-fix / nit), each with file:line and a
concrete suggestion. End with an overall verdict (approve / approve-with-nits / request-changes).
EOF

make_skill dev-write-tests \
"Use when adding or improving automated tests (unit or integration) for code — new coverage for a change, or backfilling missing tests." <<'EOF'
# Write tests

1. Identify the unit under test and its existing test framework/conventions (find sibling
   test files; match their style and location).
2. Cover: the happy path, boundary values, invalid input, and error paths.
3. One behavior per test; arrange-act-assert; descriptive test names.
4. Prefer fast, deterministic unit tests; add integration tests for cross-component behavior.
5. Run the suite and confirm the new tests pass and actually fail when the code is broken
   (don't write tautological tests).
6. Note coverage gaps you deliberately left and why.
EOF

make_skill dev-debug \
"Use when investigating a failing test, bug, or unexpected behavior — systematic root-cause analysis before attempting a fix." <<'EOF'
# Debug systematically

1. **Reproduce** — get a reliable, minimal repro. If you can't reproduce it, say so.
2. **Observe** — read the actual error/stack trace and logs; state the expected vs actual.
3. **Localize** — bisect: narrow to the smallest failing input/component. Add temporary
   logging or a failing test that captures the bug.
4. **Hypothesize** — form one testable hypothesis for the root cause; verify it before fixing.
5. **Fix the cause, not the symptom.** Then add a regression test that fails without the fix.
6. **Verify** — full suite green; the original repro no longer triggers it.

Report the root cause in one sentence, the fix, and the regression test added.
EOF

make_skill dev-refactor \
"Use when restructuring or cleaning up code without changing its behavior — safe, test-backed refactoring." <<'EOF'
# Refactor safely

1. Ensure there are tests covering the current behavior. If not, add characterization tests
   FIRST (see `dev-write-tests`) — never refactor untested code blind.
2. Make one small structural change at a time; keep tests green after each step.
3. Do not change behavior and structure in the same commit — separate them.
4. Improve: naming, duplication, long functions, unclear control flow, dead code.
5. Re-run tests + lint after each step; commit in small, reversible increments.

State what you changed and confirm behavior is unchanged (tests still green).
EOF

make_skill dev-tech-design \
"Use when designing a non-trivial feature or architectural change before coding — produce a short technical design and record the decision." <<'EOF'
# Technical design

Produce a concise design (not a novel) covering:
1. **Problem & context** — what we're solving, constraints (link the story/charter).
2. **Proposed approach** — components touched, data model, API changes, sequence of events.
   Reference/update `management/docs/architecture.md` and `api-contract.md`.
3. **Alternatives considered** — at least one, with why it was rejected.
4. **Risks & trade-offs** — perf, security, migration, rollout.
5. **Testing strategy** and **rollout/rollback plan**.

Record the decision as an ADR in `management/decisions/` using its template. Flag any scope
or timeline impact for the PM.
EOF

make_skill dev-open-pr \
"Use when preparing a change for review — creating a branch, a conventional commit, and a clear pull request with a self-review checklist." <<'EOF'
# Open a pull request

1. Branch off main: `<type>/<short-slug>` (feat/fix/chore/refactor/docs).
2. Ensure tests + lint pass locally and the diff is one focused, logical change.
3. Commit with Conventional Commits: `type(scope): summary` — imperative, concise.
4. PR description: **what** changed, **why**, **how to test**, linked story (`US-x`), and
   any risk/rollout notes. Update `management/docs/api-contract.md` if the interface changed.
5. Self-review the diff first (`dev-code-review`) — catch the obvious before a reviewer does.
6. Tick the Definition of Done boxes before requesting review.
EOF

make_skill dev-fix-bug \
"Use when fixing a reported defect — reproducing it, root-causing, fixing the cause, and adding a regression test so it cannot come back." <<'EOF'
# Fix a bug

1. Read the bug report; reproduce it reliably first (if you can't, say so).
2. Root-cause with `dev-debug` — fix the cause, not the symptom.
3. Add a regression test that fails without your fix and passes with it.
4. Run the full suite + lint; confirm the original repro is gone.
5. Update the `BUG-` item's status and push via `/sync-backlog`; note the root cause.
6. If it reveals a class of issues (a missing test area, a fragile pattern), flag it.
EOF

make_skill dev-api-endpoint \
"Use when adding or changing an API endpoint — keeping the FE/BE contract in sync and covered by tests." <<'EOF'
# Add / change an API endpoint

1. Update `management/docs/api-contract.md` FIRST: path, method, request/response, errors, auth.
2. Implement server-side per repo conventions; validate inputs; handle error cases explicitly.
3. Test the success path, validation failures, and auth/permission paths.
4. If the frontend consumes it, note the change so FE can build against the contract.
5. Preserve backward compatibility, or version the endpoint if it already has consumers.
EOF

make_skill dev-db-migration \
"Use when changing the database schema — writing a forward migration with a safe rollback and considering existing data." <<'EOF'
# Database migration

1. State the change and why (link the story/ADR).
2. Write a forward migration AND a rollback; both must run cleanly.
3. Consider existing data: defaults/backfill, nullability, large-table locking.
4. Prefer backward-compatible, multi-step changes in prod: expand → migrate → contract.
5. Test on a copy of realistic data; time it if the table is large.
6. Update affected models, `api-contract.md`, and `architecture.md`.
EOF

make_skill dev-security-review \
"Use when doing a quick security self-review of a code change before merge — validation, authz, secrets, and common web vulnerabilities." <<'EOF'
# Security self-review

Check the change against:
- **Input validation** — untrusted input validated/sanitized; parameterized queries (no injection).
- **AuthN/AuthZ** — every new endpoint/action checks identity AND permission (no IDOR).
- **Secrets** — none hardcoded; config via env; nothing sensitive logged.
- **Data exposure** — responses don't leak internal/PII fields; errors don't leak traces.
- **Dependencies** — new ones trusted and pinned.
- **Web** — XSS (output encoding), CSRF, SSRF, unsafe deserialization where relevant.

Fix blockers before merge. For a deeper pass use `sec-review` / `sec-threat-model`.
EOF

make_skill dev-performance \
"Use when investigating and improving the performance of a slow endpoint, query, or code path." <<'EOF'
# Performance optimization

1. Measure first — reproduce with a realistic workload; get a baseline. Never guess.
2. Profile to find the actual hotspot (N+1 query, missing index, allocation, blocking I/O).
3. One hypothesis → change one thing → re-measure against the baseline.
4. Common wins: fix N+1s, add indexes, cache, batch, paginate, avoid needless work.
5. Guard the win with a test/benchmark; record before/after numbers.
6. Don't micro-optimize what isn't hot.
EOF

make_skill dev-dependency-upgrade \
"Use when upgrading project dependencies safely — reviewing changes, running tests, and handling breaking changes." <<'EOF'
# Dependency upgrade

1. List what's outdated; read changelogs for breaking changes (especially major bumps).
2. Upgrade in small batches — security patches first — not everything at once.
3. Run the full suite + lint after each batch; fix breakages before proceeding.
4. Watch for transitive/peer conflicts and lockfile churn.
5. Smoke-test the app; commit each coherent batch separately with notes.
EOF

make_skill dev-spike \
"Use when doing time-boxed research or a proof-of-concept to reduce uncertainty before committing to an approach." <<'EOF'
# Spike (time-boxed research)

1. State the question the spike answers and the timebox (e.g. 1 day). Stop when time's up.
2. Explore the smallest thing that answers it — throwaway code is fine; don't polish.
3. Capture findings: what works, what doesn't, risks, and a recommendation.
4. Write it up as an ADR draft in `management/decisions/` so the team can decide.
5. Delete or clearly mark spike code — it is not production code.
EOF

fi

# ══════════════════════════════════════════════════════════════════════════════
# QC / QUALITY
# ══════════════════════════════════════════════════════════════════════════════
if want qc; then

make_skill qc-test-plan \
"Use when planning testing for a feature, sprint, or release — defining scope, approach, environments, and entry/exit criteria." <<'EOF'
# Test plan

Produce a test plan with:
1. **Scope** — what's in and explicitly out of test.
2. **Approach** — levels (unit/integration/system/UAT), manual vs automated, techniques.
3. **Environments & data** — where testing runs; test data needed.
4. **Entry criteria** — what must be true to start (e.g. build deployed, DoR met).
5. **Exit criteria** — when testing is "done" (e.g. all P1/P2 passed, no open blockers).
6. **Risks** — areas most likely to break; prioritize testing there. Link `../risk-management.md`.
7. **Deliverables** — test cases, bug reports, a sign-off note.

Base scope on the acceptance criteria in `management/scrum/product-backlog.md`.
EOF

make_skill qc-test-cases \
"Use when deriving concrete test cases from a user story's acceptance criteria — positive, negative, edge, and boundary cases." <<'EOF'
# Test cases from acceptance criteria

For the given story, read its acceptance criteria in `management/scrum/product-backlog.md`,
then produce test cases as a table:

| ID | Title | Preconditions | Steps | Test data | Expected result | Type |

Cover, for each acceptance criterion:
- **Positive** — the criterion is met on the happy path.
- **Negative** — invalid input / unauthorized / missing data is rejected gracefully.
- **Boundary** — min/max, empty, zero, very large, special characters.
- **Edge** — concurrency, interruption, back/refresh, timeouts where relevant.

Keep steps unambiguous — someone unfamiliar should be able to execute them.
EOF

make_skill qc-bug-report \
"Use when reporting a defect — producing a clear, reproducible bug report with severity and environment. Feeds the tracker via /sync-backlog." <<'EOF'
# Bug report

Write the report with these fields:
- **Title** — concise, specific (component + symptom).
- **Environment** — build/version, OS/browser, env (local/staging/prod).
- **Preconditions** — state needed to hit the bug.
- **Steps to reproduce** — numbered, minimal.
- **Expected result** vs **Actual result**.
- **Severity** (impact: blocker/critical/major/minor) and **Priority** (urgency).
- **Evidence** — logs, screenshots, error messages.
- **Notes** — regression? intermittent? workaround?

Add it to `management/scrum/product-backlog.md` as a `BUG-` item so it competes for priority,
then push to the tracker with `/sync-backlog`.
EOF

make_skill qc-regression-checklist \
"Use when building or running a regression checklist before a release to catch breakage in existing, previously-working features." <<'EOF'
# Regression checklist

1. Identify the core, high-value user journeys and any areas touched this release
   (check recent commits and the sprint backlog).
2. Build a checklist grouped by feature area; each item = a critical flow with an expected
   result and a pass/fail box.
3. Prioritize: smoke (must pass to ship) vs full regression.
4. Run it against the release candidate; record pass/fail and link bug reports for failures.
5. Keep the checklist as a living doc — add a row whenever a production bug reveals a gap.

Ship only when all smoke items pass and no open blockers remain (tie to the release exit criteria).
EOF

make_skill qc-verify-acceptance \
"Use when verifying a completed story meets its acceptance criteria and the Definition of Done before sign-off or demo." <<'EOF'
# Verify acceptance & Definition of Done

1. Pull the story's acceptance criteria from `management/scrum/product-backlog.md` and the
   `management/scrum/definition-of-done.md` checklist.
2. Execute each acceptance criterion and record pass/fail with evidence.
3. Check every DoD box (tests, review, docs/contract updated, deployed to the test env).
4. If anything fails, file bug reports (`qc-bug-report`) and mark the story NOT done —
   do not sign off partial work.
5. On full pass, note verification in the story and confirm it's ready for the sprint review.

Be the gate: "done" means done, not "done except…".
EOF

make_skill qc-automation \
"Use when converting manual test cases into automated tests, or building out a test automation suite." <<'EOF'
# Test automation

1. Automate high-value, stable, repetitive cases first (smoke + core regression) — not everything.
2. Match the project's existing test framework and structure.
3. Make tests independent, deterministic, and self-cleaning (no shared state, no flaky waits).
4. Assert on behavior/outcomes, not implementation details.
5. Wire them into CI to run on every change (`ops-ci-pipeline`).
6. Track in the test plan which manual cases are now automated.
EOF

make_skill qc-api-testing \
"Use when testing API endpoints directly — validating requests, responses, status codes, and errors against the contract." <<'EOF'
# API testing

1. Read `management/docs/api-contract.md` for expected behavior.
2. Per endpoint: valid request → correct status + body; invalid input → 4xx + error shape;
   unauthorized → 401/403; missing → 404.
3. Check boundaries, missing/extra fields, wrong types, and idempotency where relevant.
4. Verify the response schema matches the contract exactly (fields, types).
5. File failures as `qc-bug-report`s; flag contract mismatches for the dev team.
EOF

make_skill qc-performance-test \
"Use when planning or running a load/performance test — defining load profiles, targets, and interpreting results." <<'EOF'
# Performance / load test

1. Define the goal: target throughput, response-time SLA, concurrency, and the scenario.
2. Profiles: baseline, expected peak, stress (beyond peak), soak (sustained).
3. Use realistic data and think-times against a prod-like environment.
4. Measure latency percentiles (p50/p95/p99), error rate, throughput, resource use.
5. Compare to targets; identify the bottleneck; hand perf issues to dev (`dev-performance`).
6. Record results and pass/fail vs. SLA.
EOF

make_skill qc-uat \
"Use when coordinating User Acceptance Testing — preparing scenarios, guiding stakeholders, and capturing sign-off." <<'EOF'
# User Acceptance Testing (UAT)

1. Identify UAT participants (real users/stakeholders from `management/stakeholders.md`).
2. Prepare business-scenario scripts tied to acceptance criteria — in user language.
3. Set up a stable UAT environment with realistic data and access.
4. Facilitate sessions; capture issues and classify (bug vs. change request vs. training).
5. Track resolution; get explicit sign-off before release. Route scope changes to `pm-change-request`.
EOF

make_skill qc-test-report \
"Use when summarizing a test cycle — execution results, coverage, open defects, and a ship recommendation." <<'EOF'
# Test summary report

Produce a decision-oriented report:
- **Summary** — scope, dates, overall quality assessment.
- **Execution** — cases planned/executed/passed/failed/blocked (with %).
- **Defects** — open by severity; blocking issues.
- **Coverage** — what was and wasn't tested (and why).
- **Risks** — quality risks if we ship now.
- **Recommendation** — go / no-go / conditional, tied to the exit criteria.

The reader wants one answer: can we ship?
EOF

make_skill qc-accessibility \
"Use when checking a UI for accessibility — keyboard, screen-reader, contrast, and WCAG basics." <<'EOF'
# Accessibility check (WCAG)

- **Keyboard** — everything operable without a mouse; visible focus; logical tab order.
- **Screen reader** — semantic HTML, input labels, alt text, ARIA only where needed.
- **Contrast** — AA: 4.5:1 normal text, 3:1 large text.
- **Structure** — headings in order, landmarks, meaningful link text.
- **Forms** — labels, announced errors, no color-only signals.

Report each issue with the WCAG criterion and a fix; file bugs via `qc-bug-report`.
EOF

fi

# ══════════════════════════════════════════════════════════════════════════════
# PROJECT MANAGEMENT
# ══════════════════════════════════════════════════════════════════════════════
if want pm; then

make_skill pm-charter \
"Use when creating or refining the project charter — the problem, goals, scope, success criteria, and milestones at project kickoff." <<'EOF'
# Project charter

Fill or refine `management/charter.md`. Drive it out by asking (don't invent):
- **Problem/opportunity** — who feels the pain, why now.
- **Goals & objectives** — measurable outcomes.
- **Success criteria** — how we'll know it worked.
- **Scope** — explicitly in AND out (out-of-scope prevents creep).
- **Assumptions, constraints** — budget/deadline/tech/team.
- **High-level milestones** and **key deliverables**.

Keep it to one page. Where a value is unknown, leave the `<placeholder>` and flag it —
never fabricate dates, names, or numbers. Get sponsor + PM sign-off.
EOF

make_skill pm-estimate \
"Use when breaking scope into estimable pieces and facilitating story-point estimation for planning." <<'EOF'
# Estimation

1. Take the items to estimate from `management/scrum/product-backlog.md`.
2. Ensure each is understood and meets the Definition of Ready; split anything too large
   (≥13 pts) into sprint-sized stories.
3. Estimate in **story points** relative to the reference stories in
   `management/scrum/estimation-guide.md` — never in hours.
4. Facilitate Planning Poker: independent estimates, reveal together, discuss the spread
   (the gap is where hidden complexity/risk lives), re-vote to converge.
5. Record points back into the backlog. Flag items where the spread stayed wide — they need
   more refinement, not a forced number.
EOF

make_skill pm-stakeholder-update \
"Use when drafting a stakeholder communication or executive update outside the routine weekly status report (e.g. milestone, escalation, change request)." <<'EOF'
# Stakeholder update

1. Identify the audience and their interest/influence in `management/stakeholders.md` —
   tailor depth and framing accordingly (executives want status + decisions, not detail).
2. Structure: **headline** (one line), **what changed / what's needed**, **impact**
   (schedule/scope/budget), **decision or action required** with a deadline, **next steps**.
3. Use a clear RAG status. Follow the no-surprises rule — surface bad news early and plainly.
4. Match the channel/cadence in `management/communication-plan.md`.

Keep it short and skimmable. Every update should make it obvious what (if anything) the
reader must do.
EOF

make_skill pm-onboard-member \
"Use when onboarding a new team member — producing a tailored onboarding plan pointing them at the right docs, repos, and people." <<'EOF'
# Onboard a new team member

Start from `ONBOARDING.md` (the workspace baseline), then tailor a first-week plan to their
role (dev/QC/designer/etc.):
1. **Orient** — project purpose (`management/charter.md`), how the team works
   (`management/scrum/README.md`), who's who (`management/team-raci.md`).
2. **Access** — repos (backend/frontend), tracker, chat, environments; the tracker setup is
   in `management/scrum/integrations/`.
3. **Role setup** — for devs: `backend/CLAUDE.md` or `frontend/CLAUDE.md`, run the app
   locally, the relevant `dev-*` skills. For QC: the `qc-*` skills and the test plan.
4. **First task** — a small, well-scoped starter item from the backlog with a buddy assigned.
5. **Update** `management/team-raci.md` and `workload-resource.md` with the new member.

Confirm capacity impact with sprint planning before committing them to the current sprint.
EOF

make_skill pm-kickoff \
"Use when running a project kickoff — aligning the team and stakeholders on goals, scope, roles, and ways of working." <<'EOF'
# Project kickoff

Prepare a kickoff covering:
1. **Why** — problem, goals, success criteria (`management/charter.md`).
2. **What** — scope in/out, high-level milestones (`project-plan.md`).
3. **Who** — team, roles, RACI (`team-raci.md`), stakeholders.
4. **How** — Scrum cadence (`scrum/README.md`), tracker, communication plan, DoR/DoD.
5. **Risks & dependencies** known at the start (`risk-management.md`).

Output: shared understanding + action items. Record decisions in `management/decisions/`.
EOF

make_skill pm-change-request \
"Use when assessing and managing a scope change request — impact on scope, schedule, cost, and risk, plus a decision." <<'EOF'
# Change request

1. Capture the request: what, from whom, and why.
2. Assess impact: scope, schedule (velocity/roadmap), cost/capacity, risk, dependencies.
3. Options: accept (and what gives), defer, or reject — with a recommendation.
4. Get the decision from the sponsor/PO; record it as an ADR in `management/decisions/`.
5. If accepted: update `charter.md`/`project-plan.md`/backlog, re-plan capacity, communicate.

Protect the team from silent scope creep — every addition trades against something.
EOF

make_skill pm-release-plan \
"Use when planning a release — deciding scope, dates, readiness criteria, and go/no-go." <<'EOF'
# Release plan

1. Define release scope: which items/epics ship (link `scrum/roadmap.md`).
2. Set the target date and freeze/cutoff points.
3. Readiness checklist: features meet DoD, QC sign-off (`qc-test-report`), docs/release notes
   (`doc-release-notes`), deploy plan (`ops-release`), rollback ready (`ops-rollback`).
4. Go/no-go criteria and who decides.
5. Communication plan and post-release monitoring.
EOF

make_skill pm-raci \
"Use when building or updating the RACI responsibility matrix — clarifying who is Responsible, Accountable, Consulted, and Informed." <<'EOF'
# RACI matrix

1. List key activities/deliverables (rows) and roles (columns) from `team-raci.md`.
2. Assign R/A/C/I per cell. Rules: exactly **one A** per row; at least one R; don't over-C/I.
3. Fix gaps (a row with no A) and overloads (one person A on too much).
4. Review with the team so ownership is agreed, not assumed.
5. Update `management/team-raci.md`.
EOF

make_skill pm-project-closure \
"Use when closing out a project or phase — verifying deliverables, capturing lessons learned, and formally wrapping up." <<'EOF'
# Project closure

1. Confirm deliverables are done and accepted against the charter's success criteria.
2. Close out: open items handed over or dropped (with sign-off), access revoked, budget final.
3. Run a lessons-learned session (broader than a sprint retro): keep / change.
4. Write a closure summary: outcomes vs. goals, metrics, lessons, acknowledgements.
5. Archive docs; store lessons where the next project will find them.
EOF

make_skill pm-dependency-tracking \
"Use when tracking cross-team or external dependencies that could block the project." <<'EOF'
# Dependency tracking

1. Identify dependencies: what you need, from whom, by when (internal teams, vendors, APIs).
2. Log each in `project-plan.md`: item, provider, needed-by date, status, owner.
3. Confirm commitments early — don't assume. Chase before it's late.
4. Have a fallback per dependency if it slips (stub, mock, re-sequence); link `risk-management.md`.
5. Surface at-risk dependencies in status reports and standups.
EOF

make_skill pm-escalation \
"Use when structuring an escalation — raising a blocker or issue to the right level with a clear ask." <<'EOF'
# Escalation

1. State the issue crisply: what's blocked, impact (schedule/scope/cost), and since when.
2. What's been tried and why it isn't resolved at the current level.
3. The specific ask: a decision, a resource, or an unblock — with a deadline.
4. Options with a recommendation (make it easy to say yes).
5. Escalate along the path in `team-raci.md`. No-surprises rule: early, factual, unemotional.
EOF

make_skill pm-sprint-goal \
"Use when crafting a sprint goal — a single, outcome-focused objective that gives the sprint coherence and a clear success test." <<'EOF'
# Sprint goal

1. A sprint goal is ONE sentence describing the outcome/value — not a list of tickets.
2. Draw it from the top-priority backlog theme and the roadmap (`scrum/roadmap.md`).
3. Make it outcome-focused ("Users can reset their own password"), not output ("Finish US-1..5").
4. It must be testable — at review you can clearly say met / not met.
5. Use it to decide scope: committed items should serve the goal; drop those that don't.
6. Record it in the sprint's `scrum/sprints/sprint-NN/planning.md`; revisit it daily at standup.

Pairs with `/plan-sprint` (which pulls the items) — this nails the goal they serve.
EOF

make_skill pm-sprint-capacity \
"Use when calculating a team's realistic capacity for an upcoming sprint — accounting for leave, part-time, meetings, and support load." <<'EOF'
# Sprint capacity planning

1. Per person: working days in the sprint × allocation %.
2. Subtract known time off / reduced availability (`workload-resource.md`).
3. Apply a focus factor (~0.7–0.8) for ceremonies, meetings, and support/BAU — never plan at 100%.
4. Sum to team planning capacity (person-days) — this caps what you commit.
5. Sanity-check against average velocity (`velocity-and-metrics.md`); use the lower signal.
6. Flag anyone below normal availability and update `workload-resource.md`.

Feeds `/plan-sprint` and `pm-sprint-commitment`-style decisions.
EOF

make_skill pm-backlog-prioritization \
"Use when ordering or re-prioritizing the product backlog — deciding what is most valuable to do next before sprint planning." <<'EOF'
# Backlog prioritization

1. Order by value vs. effort, not by who shouts loudest. Techniques:
   - **MoSCoW** (Must/Should/Could/Won't) for release scope.
   - **Value/Effort** quadrants — high-value/low-effort first.
   - **WSJF** (cost of delay ÷ job size) when you need a sharper order.
2. Sequence dependencies first and de-risk early (do scary/unknown work sooner).
3. Keep the top of `scrum/product-backlog.md` ordered and Ready for the next 1–2 sprints.
4. The Product Owner owns the final order; make trade-offs explicit.
5. Re-prioritize regularly — priorities shift as you learn.
EOF

make_skill pm-sprint-forecast \
"Use when forecasting when scope will be done or a release will land — projecting from velocity across future sprints." <<'EOF'
# Sprint / release forecast

1. Get remaining scope in points (`scrum/product-backlog.md`) and average velocity
   (last 3 sprints, `velocity-and-metrics.md`).
2. Forecast = remaining points ÷ average velocity → sprints remaining (round up).
3. Give a **range**, not false precision: best/likely/worst velocity → a forecast cone.
4. Account for scope growth (backlogs rarely only shrink) and known capacity changes.
5. Map to calendar dates via sprint length; feed `scrum/roadmap.md` and stakeholder updates.
6. Re-forecast every sprint — it's a projection, not a promise.
EOF

make_skill pm-impediment-management \
"Use when tracking and driving sprint impediments/blockers to resolution — the core Scrum Master duty during a running sprint." <<'EOF'
# Impediment management

1. Capture every blocker in the current sprint's `scrum/sprints/sprint-NN/planning.md`
   (Impediments section): what's blocked, why, since when, owner-to-clear.
2. Triage by impact on the sprint goal — goal-threatening blockers get worked first.
3. Drive each to closure: assign an owner, act outside standup, follow up daily until gone.
4. Escalate what you can't clear at team level (`pm-escalation`) the same day — don't sit on it.
5. Watch for recurring blockers across sprints → a systemic fix / retro action.
6. Shield the team from interruptions so they can finish committed work.
EOF

make_skill pm-sprint-report \
"Use when summarizing a completed sprint for stakeholders — goal outcome, delivered value, velocity, and carry-over." <<'EOF'
# Sprint summary report

1. Pull from `scrum/sprints/sprint-NN/` (planning.md, review.md) and `velocity-and-metrics.md`.
2. Lead with the **sprint goal** and whether it was met (🟢/🟡/🔴).
3. **Delivered** — completed items framed as user value, not ticket ids.
4. **Metrics** — committed vs. completed points, commitment accuracy, carry-over.
5. **Notable** — key decisions, risks surfaced, scope changes.
6. **Next sprint** — the upcoming goal/theme.

Complements the demo (`/sprint-review`) and the weekly `/status-report` — this is the
written, stakeholder-facing wrap-up of one sprint.
EOF

make_skill pm-velocity-analysis \
"Use when analyzing velocity and sprint-metric trends — understanding what the numbers say and improving future planning." <<'EOF'
# Velocity & metrics analysis

1. Review recent sprints in `velocity-and-metrics.md`: velocity, commitment accuracy,
   carry-over, scope added mid-sprint.
2. Read trends, not single points:
   - Wildly swinging velocity → inconsistent estimates or unstable capacity.
   - Chronic carry-over → over-committing; plan below average.
   - High mid-sprint scope added → weak planning or poor protection of the sprint.
   - Burndown flat-then-cliff → stories not sliced small enough, or hidden blockers.
3. Plan from **average** (not best) velocity; exclude anomalous sprints, noting why.
4. Turn findings into concrete changes (smaller stories, firmer DoR, better capacity math).
5. Never use velocity to compare people or as a target — that corrupts the estimates.
EOF

fi

# ══════════════════════════════════════════════════════════════════════════════
# DEVOPS / RELEASE
# ══════════════════════════════════════════════════════════════════════════════
if want ops; then

make_skill ops-ci-pipeline \
"Use when setting up or fixing a CI pipeline — automated build, test, and lint gates on every change." <<'EOF'
# CI pipeline

1. Detect the stack and CI system (GitHub Actions, GitLab CI, etc.).
2. Stages: install → lint → build → test (unit + integration) → (optional) package.
3. Run on every PR; block merge on failure. Cache dependencies for speed.
4. Keep secrets in the CI secret store — never in the config file.
5. Fast feedback: fail early, parallelize, aim for a few minutes end to end.
EOF

make_skill ops-deploy \
"Use when deploying an application to an environment — a safe, repeatable deployment." <<'EOF'
# Deploy

1. Confirm what's being deployed (version/commit) and to which environment.
2. Pre-checks: tests green, migrations ready (`dev-db-migration`), config/secrets in place.
3. Deploy via the project's mechanism; prefer zero-downtime (rolling/blue-green) for prod.
4. Sequence migrations correctly relative to the deploy (expand/contract).
5. Smoke-test after; watch logs/metrics. Keep `ops-rollback` ready.
6. Record what was deployed, when, and by whom.
EOF

make_skill ops-release \
"Use when cutting a release — versioning, tagging, release notes, and the release checklist." <<'EOF'
# Cut a release

1. Decide the version (semver: major/minor/patch by change type).
2. Ensure the release commit is green and scope-complete (`pm-release-plan`).
3. Tag the release; generate release notes (`doc-release-notes`).
4. Run the checklist: QC sign-off, docs, deploy plan, rollback, stakeholders informed.
5. Deploy (`ops-deploy`), verify, and announce.
EOF

make_skill ops-incident \
"Use when responding to a production incident and running a blameless postmortem afterward." <<'EOF'
# Incident response & postmortem

**During:**
1. Assess severity/impact. 2. Declare the incident, assign a lead, update stakeholders.
3. Mitigate FIRST (rollback / feature-flag / scale) — restore service before root-causing.
4. Keep a timeline.

**After (blameless postmortem):**
5. Write up: timeline, impact, root cause, what went well/badly, action items with owners.
6. Feed actions into the backlog and `risk-management.md`. Focus on systems, not blame.
EOF

make_skill ops-rollback \
"Use when planning or executing a rollback after a bad deploy — reverting safely to a known-good state." <<'EOF'
# Rollback

1. Decide rollback vs. fix-forward by severity and confidence (when in doubt, roll back).
2. Revert to the last known-good version via the deploy mechanism.
3. Handle data/migrations carefully — a schema change may not be trivially reversible
   (why `dev-db-migration` uses expand/contract + a rollback).
4. Verify service is restored; communicate status.
5. Follow up with `ops-incident` and a proper fix.
EOF

make_skill ops-runbook \
"Use when writing an operational runbook — step-by-step procedures for routine ops and common incidents." <<'EOF'
# Operational runbook

Per procedure, document:
- **When to use it** (trigger/symptom).
- **Prerequisites** (access, tools).
- **Steps** — exact, copy-pasteable commands; what to expect after each.
- **Verification** — how to confirm it worked.
- **Rollback / escalation** if it doesn't.

Cover deploy, rollback, restart, common alerts, backup/restore. A stale runbook fails at 3am.
EOF

make_skill ops-monitoring \
"Use when setting up logging, metrics, and alerting for a service so problems are caught before users report them." <<'EOF'
# Monitoring & alerting

1. **Logs** — structured, correlation ids, no secrets/PII.
2. **Metrics** — the four golden signals: latency, traffic, errors, saturation.
3. **Alerts** — on user-facing symptoms (error rate, latency SLA), not noisy internals; each
   alert must be actionable and link a runbook.
4. **Dashboards** — per service, health at a glance.
5. Define SLOs; alert before they're breached. Note where dashboards live in `architecture.md`.
EOF

fi

# ══════════════════════════════════════════════════════════════════════════════
# BUSINESS ANALYSIS
# ══════════════════════════════════════════════════════════════════════════════
if want ba; then

make_skill ba-requirements \
"Use when eliciting and documenting requirements — turning stakeholder needs into clear, testable functional and non-functional requirements." <<'EOF'
# Requirements

1. Elicit from stakeholders (interviews, examples, existing process). Ask "why" to find the real need.
2. Separate **functional** (what it must do) from **non-functional** (performance, security,
   usability, compliance).
3. Write each requirement clear, atomic, testable, unambiguous — avoid solutioning.
4. Prioritize (MoSCoW); note assumptions, constraints, open questions.
5. Trace requirements → backlog items so nothing is lost. Confirm with stakeholders.
EOF

make_skill ba-user-story \
"Use when writing user stories — well-formed, INVEST-quality stories with clear value and acceptance criteria." <<'EOF'
# User story

1. Format: *As a `<role>`, I want `<goal>` so that `<benefit>`.* The benefit is the point.
2. Apply **INVEST**: Independent, Negotiable, Valuable, Estimable, Small, Testable.
3. Split too-big stories by workflow step, data variation, or happy/edge path — NOT by tech layer.
4. Add testable acceptance criteria (`ba-acceptance-criteria`).
5. Add to `management/scrum/product-backlog.md`; ensure it can meet the Definition of Ready.
EOF

make_skill ba-process-map \
"Use when mapping a business process — documenting the as-is flow and designing an improved to-be flow." <<'EOF'
# Process map

1. Define scope: trigger (start), outcome (end), and the actors involved.
2. Map **as-is**: each step, decision, handoff, and system; note pain points, delays, rework.
3. Design **to-be**: remove waste, automate, simplify handoffs; show the delta.
4. Use simple swimlanes (actor per lane, steps in order) — text or diagram.
5. Identify what to-be needs (features → backlog) and its benefits.
EOF

make_skill ba-acceptance-criteria \
"Use when writing acceptance criteria for a story — clear, testable conditions that define done for that story." <<'EOF'
# Acceptance criteria

1. Prefer Given/When/Then: *Given `<context>`, when `<action>`, then `<outcome>`.*
2. Cover the happy path AND key negative/edge cases (invalid, empty, unauthorized).
3. Each criterion must be objectively testable — no "works well", "fast", "user-friendly".
4. Keep them about behavior/outcomes, not implementation.
5. They feed `qc-test-cases` and `qc-verify-acceptance` — make them unambiguous.
EOF

fi

# ══════════════════════════════════════════════════════════════════════════════
# SECURITY
# ══════════════════════════════════════════════════════════════════════════════
if want sec; then

make_skill sec-threat-model \
"Use when threat-modeling a feature or system — identifying threats (STRIDE) and mitigations during design." <<'EOF'
# Threat model (STRIDE)

1. Diagram the system: components, data flows, trust boundaries, entry points.
2. Enumerate threats with **STRIDE** per element/flow: Spoofing, Tampering, Repudiation,
   Information disclosure, Denial of service, Elevation of privilege.
3. Rate each by likelihood × impact.
4. Define a mitigation for each meaningful threat (authn, validation, encryption, rate-limit,
   least privilege, auditing).
5. Record in `management/decisions/`; feed high risks into `risk-management.md`.
EOF

make_skill sec-review \
"Use when doing a focused security review of a change or feature — deeper than the dev self-check." <<'EOF'
# Security review

Review across:
- **AuthN/AuthZ** — correct identity and permission checks on every path; no IDOR.
- **Input/output** — injection (SQL/command/template), XSS, deserialization, path traversal.
- **Data** — encryption in transit/at rest, PII handling, least-exposure responses, safe logging.
- **Secrets & config** — no hardcoded secrets; secure defaults.
- **Dependencies** — known vulns (`sec-dependency-audit`).
- **Errors** — no sensitive info in messages/traces.

Report by severity with remediation; block merge on high/critical.
EOF

make_skill sec-dependency-audit \
"Use when auditing project dependencies for known vulnerabilities and supply-chain risk." <<'EOF'
# Dependency audit

1. Run the ecosystem's audit tool (npm audit, pip-audit, etc.) or check an advisory DB.
2. Triage by severity and whether the vulnerable path is actually used.
3. Remediate: upgrade (`dev-dependency-upgrade`), patch, or mitigate; document accepted risks.
4. Watch for unmaintained / typosquatted / over-permissioned packages.
5. Make it recurring — wire an audit step into CI (`ops-ci-pipeline`).
EOF

fi

# ══════════════════════════════════════════════════════════════════════════════
# UX / DESIGN
# ══════════════════════════════════════════════════════════════════════════════
if want ux; then

make_skill ux-spec \
"Use when turning a user story into a UI/interaction specification — screens, states, and behavior for developers to build." <<'EOF'
# UI / interaction spec

1. Identify the screens/components and the user flow through them.
2. Specify each state: default, loading, empty, error, success, edge (long text, no data).
3. Define interactions: inputs, validation, feedback, transitions, edge behaviors.
4. Note content (labels, messages), responsive behavior, and accessibility (`qc-accessibility`).
5. Tie it to the acceptance criteria so design, dev, and QC share one source.
EOF

make_skill ux-design-review \
"Use when reviewing a UI design or implementation for usability, consistency, and adherence to the design system." <<'EOF'
# Design review

Review against:
- **Usability** — clear, low-friction; obvious primary action; good error prevention/recovery.
- **Consistency** — matches the design system/patterns; reuses components.
- **Content** — clear, concise labels and messages.
- **States** — loading/empty/error/success all handled.
- **Accessibility** — contrast, focus, keyboard, labels (`qc-accessibility`).
- **Responsive** — works across target screen sizes.

Give specific, actionable feedback prioritized by user impact.
EOF

make_skill ux-usability-test \
"Use when planning or running a usability test — observing real users to find friction in a design or flow." <<'EOF'
# Usability test

1. Define what you're testing and the questions to answer.
2. Recruit a few representative users (≈5 finds most issues).
3. Write realistic task scenarios (goals, not step-by-step instructions).
4. Observe: what they do, where they hesitate/fail, what they say. Don't lead or help.
5. Synthesize findings by severity; turn top issues into backlog items.
EOF

fi

# ══════════════════════════════════════════════════════════════════════════════
# DOCUMENTATION
# ══════════════════════════════════════════════════════════════════════════════
if want doc; then

make_skill doc-release-notes \
"Use when writing user-facing release notes — what changed in a release, in the user's language." <<'EOF'
# Release notes

1. Group changes: ✨ New · 🔧 Improved · 🐛 Fixed · ⚠️ Breaking / action-required.
2. Write for the user — the benefit/impact, not the commit message.
3. Lead with what matters most; call out anything requiring user action.
4. Include version and date; link docs for big features.
5. Source from the release scope (`pm-release-plan`) and merged PRs.
EOF

make_skill doc-user-guide \
"Use when writing end-user documentation — how to use a feature or the product, task-oriented." <<'EOF'
# User guide

1. Organize by user **task/goal**, not by feature/menu ("How to reset your password").
2. Each task: brief intro, numbered steps, expected result, screenshot placeholder.
3. Plain language; define jargon; assume no prior knowledge.
4. Add a short troubleshooting / FAQ for common problems.
5. Note the version it applies to; keep it in step with the UI.
EOF

make_skill doc-api-docs \
"Use when writing API reference documentation — endpoints, params, and examples derived from the contract." <<'EOF'
# API reference docs

1. Base it on `management/docs/api-contract.md` — keep them consistent.
2. Per endpoint: purpose, method + path, auth, params (types, required), response schema, errors.
3. Include a copy-pasteable request example and a sample response.
4. Document auth, pagination, rate limits, and versioning once, up front.
5. Keep examples runnable and accurate — wrong examples erode trust fast.
EOF

make_skill doc-readme \
"Use when writing or improving a repository README — orienting a newcomer to what the project is and how to run it." <<'EOF'
# README

Cover concisely:
1. **What** it is and does (one paragraph).
2. **Quick start** — prerequisites, install, configure (`.env`), run — copy-pasteable.
3. **Project structure** — the key folders.
4. **Testing** — how to run tests.
5. **Contributing** — branching/commits, and where deeper docs live.

Optimize for someone who cloned it two minutes ago.
EOF

fi

cat > "$SKILLS_DIR/README.md" <<'DOC'
# Skills — standard structure

Every skill follows the standard Claude Code skill layout:

    <skill-name>/
    ├── SKILL.md       # required — the instructions Claude follows (YAML frontmatter + body)
    ├── references/    # optional — extra docs Claude reads on demand
    ├── scripts/       # optional — executable helpers the skill can run
    ├── templates/     # optional — file templates the skill fills in
    └── assets/        # optional — images or other static files

The `description` in each SKILL.md is what triggers the skill — keep it specific.

The subfolders ship empty (`.gitkeep`). **Fill them per project** to match your source code —
e.g. a real lint/test command in `dev-code-review/scripts/`, a PR body in
`dev-open-pr/templates/`, or a coding-standards doc in `dev-code-review/references/` — then
reference them from that skill's SKILL.md so Claude uses them.

Regenerate all skills with `create-skills.sh` (from the template root). `--role` scopes it.
DOC

echo ""
echo "Done — generated $COUNT skill(s) in $SKILLS_DIR"
echo "They are model-invoked: Claude selects a skill by its description when a matching task"
echo "comes up. Open the workspace root in Claude Code to make them available."
