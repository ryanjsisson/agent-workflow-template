# Architecture Decisions

Locked decisions for V2. Do not re-debate these during implementation.

## Stack

- Keep Flask for V2; refactor in place, no framework swaps
- Supabase / PostgreSQL for all durable product state
- Fly.io for deployment, GitHub Actions for CI/CD
- Jinja2 templates + vanilla JS for frontend

## Ownership Model

- `user` is the login/auth boundary (Supabase `auth.users`)
- `trader` is a strategy or account grouping inside a user
- `broker_account` is a first-class entity, belongs to exactly one trader at a time
- A broker account is identified by `broker + account_hash`; `account_mask` is the UI identity

## Trade Import Rules

- Do not dedupe trades by field fingerprints — legitimate duplicate-looking trades can exist
- Each import replaces trades only for the covered account + date range
- Preserve all history outside the imported range
- `trade_imports` tracks metadata: source file, account, date range, row count
- Cash rows are excluded from trade analysis
- Dividends and fees are stored in the trade ledger alongside buy/sell

## Lots Rules

- Fidelity is the V2 lots source of truth; Schwab lots are deferred
- Lot identity comes from `(source_lots_raw_id, source_row_ordinal)`, not field-value fingerprinting
- Raw lots uploads are stored as audit artifacts in `lots_raw`
- Normalized per-lot rows go in `lots`
- One combined trader-day snapshot per day in `lots_daily_snapshots`
- Same-day re-uploads replace normalized lots and rebuild the snapshot
- Do not store `current_value`, `gain_or_loss`, or `gain_or_loss_pct` in `lots` or `lots_daily_snapshots`
- Cash handling is deferred; do not force cash into `lots` as a pseudo-lot

## Shared Dependencies

- `broker_accounts` find-or-create logic is shared by both lots and trades pipelines
- Account-hash derivation must be consistent across both import paths
- Both import paths write to `broker_accounts` first, then their own tables

## Market Data

- Do not treat market quotes or price-derived values as durable product state
- Cache fast-stale data in frontend, server memory, or a cache layer
- Durable tables store user-owned truth only: trades, lots, tags, watchlists, alerts, account structure
- `ticker_cache` exists in V1 — Phase 0 retirement decision pending

## Backend Refactor Direction

- Split `app.py` gradually: extract services/helpers before proposing framework swaps
- Target structure: routes/, services/, repositories/ (not required all at once)
- Protect auth and scoping boundaries around user, trader, and broker_account

## Collaboration

- Use agent folders as scoped operating context, not as a substitute for repo docs
- Put cross-cutting rules in `team/shared/`
- Keep agent prompts grounded in this repo's actual architecture, not a hypothetical future stack
