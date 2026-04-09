---
description: "Testing conventions for this repo (pytest). Use when creating or editing tests."
applyTo: "tests/**"
---
# Testing guidelines (pytest)

- Prefer small, behavior-focused tests (one behavior per test when practical).
- Use Arrange → Act → Assert structure.
- Keep tests deterministic: no network calls, no real external services.
- Prefer factories/fixtures over copy-pasting large dicts.
- When fixing a bug, add a regression test that fails before the fix.
- Don’t rewrite unrelated tests; keep changes scoped to the request.
