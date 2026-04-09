# GitHub PR Runbook

This repo ships from `main`. Keep PRs small, scoped, and easy to review.

## When to Open a PR

- Open a PR as soon as the branch has a coherent direction (even if not finished).
- One logical scope per PR. Do not bundle unrelated changes.
- For new features or refactors: write a spec first in `planning/goals/`.

## Before You Request Review

- Confirm the spec exists (when applicable): `planning/goals/<goal>.md`.
- Confirm you did not violate locked decisions in `team/shared/knowledge/architecture-decisions.md`.
- Run the most relevant tests for what you changed.
- Call out any schema changes explicitly.

## What Reviewers Need to Know

Include in the PR description:

- What changed (1–3 bullets)
- Why (user/feature intent)
- How to test (exact commands)
- Schema impact (SQL files changed, migrations needed, RLS implications)
- Risk areas / rollback notes

## Testing Guidance (Repo Defaults)

Prefer targeted tests first.

- Python unit tests: `python -m pytest -q`
- Single test file: `python -m pytest path/to/test_file.py -v`

When you touched import logic, scoping, or data shaping, call that out and include the relevant test coverage.

## Data / Supabase Notes

If your PR touches Supabase tables, RLS, or write paths:

- State which tables are affected
- State the trader/user scoping assumptions
- Link the relevant patterns doc: `team/shared/knowledge/supabase-patterns.md`

## Deploy Notes

- Merging to `main` deploys to Fly.io via GitHub Actions.
- If the PR is risky, consider merging during a time you can watch the deploy.

## Branch Hygiene

- Delete the branch after merge (GitHub can auto-delete head branches).
- Keep only `main` long-lived.

## Agent Handoff Checklist

Keep this flow tight to avoid process bloat:

- Andy Ant (Implementer): code + tests + notes
- Mona Mole (Shipper): commit + push + open PR
- Copilot PR review: first pass
- Raegan Raven (Architect): decide refactor now vs keep going
- Mila Meerkat (Master Reviewer): final “ship it” vs “back to Implementer”

## GitHub CLI (gh) Workflow

You can open and manage PRs from the terminal.

- Confirm auth + repo access:
	- `gh auth status`
	- `gh repo view`
- Create a PR (interactive): `gh pr create --base main --head <branch>`
- Create a PR (auto-fill from commits): `gh pr create --base main --head <branch> --fill`
- View PR + checks:
	- `gh pr status`
	- `gh pr view <number> --web`
	- `gh pr checks <number> --watch`

Reminder: merging to `main` triggers a Fly.io deploy — merge intentionally and watch checks.
