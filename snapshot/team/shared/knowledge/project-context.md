# Project Context

## What This Repo Is

007 Finance Webapp - a personal investment tracking and stock research platform for active investors managing strategies across broker accounts. Built as a daily decision dashboard.

- Flask backend with a monolith in `app.py` that is being split gradually
- PostgreSQL via Supabase
- Supabase auth with RLS on user-data tables
- Jinja templates, vanilla JavaScript, and CSS custom properties
- Deployed to Fly.io via GitHub Actions on push to `main`
- Market data from yfinance and Finnhub APIs
- API keys in `.env`, never committed

## Core Product Direction

- Holdings truth comes from lots
- Intent and activity come from trades
- The app should help the user answer: what changed, what matters today, and what to look at next
- Fidelity is the V2 lots truth source; Schwab lots are deferred
- Trades are imported per broker account and treated as truth for the imported date range
- Fast-stale market data is cached, not stored as durable product state

## Domain Glossary

| Term | Meaning |
|------|---------|
| `user` | Supabase auth identity. Owns everything. |
| `trader` | Strategy or account grouping within a user. |
| `broker_account` | A Fidelity or Schwab account that belongs to exactly one trader at a time. |
| `lots_raw` | Original lots upload blob, stored for auditability. |
| `lots` | Normalized per-lot rows, the holdings truth layer. |
| `lots_daily_snapshots` | One combined trader-level holdings summary per day. |
| `trades` | Historical buy, sell, dividend, fee, and other activity. |
| `trade_imports` | Metadata about one import: source file, account, date range, row count. |

## Current State

V1 is live. The V2 data model has been merged. Implementation is starting.

- V2 plan: `planning/docs/v2-master-plan.md`
- Implementation specs: `planning/goals/`

## Key Directories

| Path | Contents |
|------|----------|
| `app.py` | Main Flask app and route entry point |
| `app/templates/` | Jinja HTML templates |
| `app/static/` | CSS, JS, and images |
| `app/fidelity/` | Fidelity scripts and source artifacts |
| `database/` | V1 and V2 schema files plus execution-order SQL |
| `planning/docs/` | V2 master plan and other planning docs |
| `planning/goals/` | Implementation specs for active projects |
| `team/` | AI agent onboarding and shared operating docs |
| `workspace/` | Scratch notes, mockups, and working files |

## V1 Tables

| Table | Purpose | V2 Replacement |
|-------|---------|----------------|
| `transactions` | Schwab trades with fingerprint dedupe | `trades` + `trade_imports` |
| `positions` | Latest parsed positions per broker as JSONB | `lots` + `lots_daily_snapshots` |
| `fidelity_lots` | Raw Fidelity lots JSON | `lots_raw` |
| `fidelity_snapshots` | Daily position summaries | `lots_daily_snapshots` |
| `traders` | Strategy groupings per user | Reworked in V2 |
| `watchlist` | Per-user ticker watchlist | `watchlist_targets` |
| `ticker_cache` | Shared market cache | Retirement decision pending |

## V2 Tables

| Table | Purpose |
|-------|---------|
| `traders` | Strategy and account-group containers |
| `broker_accounts` | First-class account identity using broker, account hash, and mask |
| `trade_imports` | One row per imported account/date-range window |
| `trades` | Full trade ledger |
| `lots_raw` | Raw Fidelity upload blobs |
| `lots` | Normalized per-lot rows |
| `lots_daily_snapshots` | Combined trader-day holdings summary |
| `ticker_tags` | Per-user global tags |
| `watchlist_targets` | Per-trader watchlist targets |
| `alert_rules_muted` | Mute state per ticker and rule |
| `alerts` | Persistent alert state |

## Working Principles For Agents

- Preserve current product behavior unless the task is intentionally changing it
- Prefer incremental refactors over broad rewrites
- Keep user-owned truth separate from derived or cached market data
- Be explicit about auth boundaries and account and trader scoping
- When in doubt, align with `planning/docs/v2-master-plan.md`
- Never touch `.env`
- Use shared docs in `team/shared/knowledge/` as the canonical source for architecture and workflow rules
