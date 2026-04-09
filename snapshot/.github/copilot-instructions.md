# 007 Finance Webapp — Copilot Instructions

## Project shape
- Flask-first backend. Avoid FastAPI unless explicitly requested.
- Frontend is Jinja templates + vanilla JS. Avoid React rewrites.
- Durable truth lives in Supabase/Postgres. Market/quote data may be cached and can be stale.

## Guardrails
- Never edit `.env` files.
- Never touch `workspace/` or `legacy/` unless explicitly asked.
- Merging to `main` can trigger a live Fly.io deploy — confirm intent before pushing/merging to `main`.
- Follow locked decisions: `team/shared/knowledge/architecture-decisions.md`.
- For any Supabase writes / scoping / RLS concerns, follow: `team/shared/knowledge/supabase-patterns.md`.

## Workflow expectations
- Prefer small, focused PR-sized changes.
- For feature/refactor work, create or update a spec in `planning/goals/` before major implementation.
- Preserve existing behavior unless the request explicitly changes product behavior.
- Review flow (default): Andy Ant (Implementer) → Mona Mole (Shipper) → Copilot PR first-pass review → Raegan Raven (Architect) decision → Mila Meerkat (Master Reviewer) final gate.

## Verification
- Run the most relevant tests for code you change.
- If tests fail for reasons unrelated to your change, call it out; don’t “fix the world.”
