# 007 Finance Webapp Router

This file is a high-level router for Claude-style work in this repo.

Do not load everything at once. Start here, then read only the files relevant to the task.

## First Read

Before doing substantial work, load these shared docs as needed:

- `team/shared/knowledge/project-context.md`
- `team/shared/knowledge/architecture-decisions.md`
- `team/shared/knowledge/supabase-patterns.md`
- `team/shared/knowledge/workflow.md`

For broader project context, use:

- `planning/docs/`
- `planning/goals/`

## Agent Router

Use the named agents under `team/agents/` as specialized sub-agents or focused instruction sets.

### Benji Beaver
- Path: `team/agents/Benji Beaver - Data Engineer/README.md`
- Use for: imports, SQL, schema design, normalization, source-of-truth logic, broker data modeling

### Oscar Octopus (Backend)
- Path: `team/agents/Oscar Octopus - Backend Developer/README.md`
- Use for: Flask routes, backend services, auth boundaries, Supabase write paths, API behavior

### Percy Peacock (Frontend)
- Path: `team/agents/Percy Peacock - Frontend Developer/README.md`
- Use for: Jinja templates, vanilla JS, dashboard clarity, form flow, layout, CSS polish

## Routing Rules

- If a task is mostly import logic or schema behavior, give it to Benji.
- If a task is mostly route logic, persistence, or auth/scoping, give it to Oscar.
- If a task is mostly UI behavior or screen clarity, give it to Percy.
- If a task crosses boundaries, coordinate explicitly and keep ownership clear.

## Repo Guardrails

- Never touch `.env`.
- Never touch `legacy/` unless explicitly asked.
- Follow locked decisions in `team/shared/knowledge/architecture-decisions.md`.
- Follow workflow expectations in `team/shared/knowledge/workflow.md`.
- Use `team/shared/knowledge/supabase-patterns.md` before changing RLS, imports, or Supabase writes.
- For frontend work, use the repo CSS palette variables and do not hardcode colors.

## Progressive Disclosure

- Do not load every agent file by default.
- Read the shared knowledge first.
- Load only the specific agent README, command, knowledge, or skill file needed for the task.
- Prefer narrow context over giant instruction dumps.

## Actionable Defaults

- Write or update a scoped spec in `planning/goals/` before major implementation work.
- Keep PRs focused to one logical change area.
- Preserve current behavior unless the task explicitly changes product behavior.
- Prefer incremental refactors over rewrites.

## Project Reality

- This repo is currently Flask-first, not FastAPI-first.
- Frontend work is Jinja plus vanilla JS, not React-first.
- Durable truth lives in Supabase/Postgres.
- Fast-stale market data should be cached, not treated as durable database state.
