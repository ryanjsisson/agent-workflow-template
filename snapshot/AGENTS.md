# 007 Finance Webapp — AGENTS.md

This file is a lightweight, cross-agent entrypoint for how to work in this repo.

## Non-negotiables
- Never edit `.env` files.
- Never touch `workspace/` or `legacy/` unless explicitly asked.
- Keep changes PR-sized and focused; preserve existing behavior unless explicitly requested.

## Source of truth docs
- Router / scope: `CLAUDE.md`
- Locked decisions: `team/shared/knowledge/architecture-decisions.md`
- Supabase/RLS/write-path patterns: `team/shared/knowledge/supabase-patterns.md`
- Workflow expectations: `team/shared/knowledge/workflow.md`
- PR expectations: `planning/docs/github-pr-runbook.md`

## Stack reality
- Backend: Flask (no framework swaps unless explicitly requested)
- Frontend: Jinja templates + vanilla JS (no React rewrite)
- Durable state: Supabase/Postgres (market/quotes may be cached and stale)

## Testing
- Prefer targeted tests first.
- Default: `python -m pytest -q`
- Single file: `python -m pytest path/to/test_file.py -v`
