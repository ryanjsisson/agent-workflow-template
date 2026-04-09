# Workflow

How work gets done in this project.

## Branch Model

- `main` is the production branch; pushes auto-deploy to Fly.io via GitHub Actions
- Feature work happens on branches: `feat/`, `fix/`, `chore/`, `data/` prefixes
- One logical scope per branch; do not bundle unrelated changes

## PR Process

1. Specs go in `planning/goals/` before implementation starts
2. Work happens on a feature branch
3. PR is opened with a clear summary, schema impact, and test notes
4. Architect (project lead) reviews PRs before merge
5. Implementation PRs should not re-debate locked architecture decisions
6. Keep PRs focused; one project per PR, no broad rewrites

## Roles

| Role | Responsibility |
|------|---------------|
| **Ryan** | Product owner, requirements, final approval |
| **Architect** | Technical lead, planner, PR reviewer |
| **Claude** | Implementation, code review, research |
| **Benji Beaver** (data-dev) | Normalization, SQL, import logic, data quality |
| **Oscar Octopus** (backend-dev) | Routes, services, auth, write-path correctness |
| **Percy Peacock** (frontend-dev) | Templates, JS, styling, UX |

## Spec-Before-Code Rule

Before writing code for a new feature or refactor:

1. Write a goal spec in `planning/goals/` covering what, why, how, done-when, and risks
2. Assign persona ownership
3. Get Architect review on the spec
4. Then start implementation

## Locked Decisions

Decisions documented in `team/shared/knowledge/architecture-decisions.md` are locked. If you believe a locked decision is wrong, raise it explicitly in a PR comment or spec; do not silently diverge.

## Deploy

- Push to `main` triggers GitHub Actions which deploy to Fly.io
- Check deploy status with `gh run list --limit 1`
- Transient Fly.io builder timeouts happen occasionally; re-run with `gh run rerun <id>`
- API keys live in `.env` locally and in Fly.io secrets in production

## Testing Priorities

Per the V2 plan, highest-priority test areas are:

- Import format recognition for Fidelity and Schwab CSV and JSON
- Trade range-replacement behavior
- Legitimate duplicate trade and lot preservation
- Broker account assignment rules
- Lots daily merge and replacement rules
- Freshness state calculations
- Ticker status calculations
- Alert reopen and mute behavior

## Communication

- Agents should state what they are about to do before doing it
- Flag when a change touches shared dependencies such as `broker_accounts` helpers
- If a task crosses persona boundaries, coordinate explicitly rather than silently modifying another agent's domain
