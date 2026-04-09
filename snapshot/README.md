# 007 Finance Webapp

Personal investing web app for tracking holdings, imports, stock research, and daily decision support.

This repo is currently a Flask app backed by Supabase/Postgres and is in the middle of a V1 to V2 data-model transition. The short version: V1 is live, V2 is designed, and the codebase is being refactored in place instead of rewritten from scratch.

## What This App Is

The app is meant to help an investor answer a few daily questions:

- What changed in my holdings or trades?
- What looks stale or needs attention?
- What do I currently own, and why?
- What should I look at next?

Today the repo includes:

- brokerage import flows
- Fidelity lots workflows
- trader profiles and broker-account grouping
- stock research and Buffett-style scoring
- dashboard, alerts, portfolio, and settings views

## Current Stack

- Backend: Flask, Python
- Database: Supabase / PostgreSQL
- Frontend: Jinja templates, vanilla JavaScript, CSS
- Market data: yfinance and Finnhub
- Deployment: Fly.io via GitHub Actions

## How The Repo Is Organized

### Runtime App

- `app.py`: current Flask entry point and main route module
- `app/templates/`: Jinja templates
- `app/static/`: frontend assets
- `app/fidelity/`: Fidelity scripts and source artifacts

### Database

- `database/schema.sql`: current production-oriented schema
- `database/schema_v2.sql`: V2 target schema draft
- `database/v2/`: ordered V2 execution files

### Planning

- `planning/docs/`: architecture, data model, and V2 planning docs
- `planning/goals/`: scoped project specs for active work

Notable planning docs include:
- `planning/docs/v2-master-plan.md`
- `planning/docs/logic.md`
- `planning/docs/routes.md`

### Team / Agent System

- `team/`: named agent playbooks, shared knowledge, commands, and handoff templates

### Scratch / Working Files

- `workspace/`: notes, mockups, design work, and temporary working materials

## If You Are New To The Repo

Read these in roughly this order:

1. `README.md`
2. `planning/docs/v2-master-plan.md`
3. `planning/docs/logic.md`
4. `team/shared/knowledge/project-context.md`
5. `team/shared/knowledge/architecture-decisions.md`
6. `team/shared/knowledge/supabase-patterns.md`
7. `team/shared/knowledge/workflow.md`

That sequence gives you:

- what the app is
- where the repo is going
- how the runtime and data flow currently work
- what decisions are locked
- how work is supposed to happen

## Named Agents

The repo uses named agent playbooks under `team/`:

- Benji Beaver: data modeling, imports, SQL, normalization
- Oscar Octopus: backend routes, services, auth, write paths
- Percy Peacock: templates, interaction flow, dashboard clarity, styling

Copilot custom agents use persona+role display names:

- Raegan Raven — Architect
- Benji Beaver — Data Engineer
- Oscar Octopus — Backend Developer
- Percy Peacock — Frontend Developer
- Andy Ant — Implementer
- Mona Mole — Shipper
- Mila Meerkat — Master Reviewer

See `team/README.md` for the team router and handoff language.

## Copilot Agent Model Defaults

This repo uses VS Code Copilot custom agents under `.github/agents/`. Each agent has a `model:` preference list (primary + fallback) to balance quality, speed, and cost.

Current defaults (see the agent files for source of truth):

- Raegan Raven — Architect: Claude Opus 4.6 → GPT-5.2
- Andy Ant — Implementer: GPT-5.3-Codex → Claude Sonnet 4.6
- Percy Peacock — Frontend Developer: Claude Sonnet 4.6 → GPT-5 mini
- Oscar Octopus — Backend Developer: GPT-5.4 → Claude Sonnet 4.5
- Benji Beaver — Data Engineer: Gemini 3.1 Pro (Preview) → GPT-5.2
- Mila Meerkat — Master Reviewer: Claude Opus 4.6 → GPT-5.3-Codex
- Mona Mole — Shipper: GPT-5.4 → Gemini 2.5 Pro

Note: model availability and exact naming can vary by Copilot environment; if a model label doesn’t resolve, update the `model:` list in the corresponding `.github/agents/*.agent.md`.

## Local Setup

```bash
pip install -r requirements.txt
cp .env.example .env
python app.py
```

Then open `http://localhost:5000`.

## Environment Variables

| Variable | Purpose | Where To Get It |
|---|---|---|
| `FINNHUB_API_KEY` | Finnhub market/profile data | Finnhub dashboard |
| `SUPABASE_URL` | Supabase project URL | Supabase project settings |
| `SUPABASE_KEY` | Supabase service-role key used by the backend | Supabase Data API settings |

## Database Direction

Current durable data is still partly V1-shaped, but V2 introduces the cleaner long-term model:

- `broker_accounts`
- `trade_imports`
- `trades`
- `lots_raw`
- `lots`
- `lots_daily_snapshots`

The intent behind V2 is:

- holdings truth comes from lots
- trade history captures intent and activity
- market data is cached, not stored as durable truth
- user, trader, and broker-account boundaries are explicit

## Fidelity Lots Workflow

At a high level:

1. Log into Fidelity and open Tax Lots
2. Run the scraper script from `app/fidelity/`
3. Save the exported file
4. Process it through the app/report flow

Check the planning docs before changing this workflow, since it is actively being migrated into the V2 model.

## Important Notes

- Fast-stale market data should be cached, not stored as durable truth
- Holdings truth comes from lots
- Trade imports are source truth for the imported account/date range
- The app is being refactored in place, not rewritten from scratch
- `team/` is for operating context and collaboration, not runtime code
