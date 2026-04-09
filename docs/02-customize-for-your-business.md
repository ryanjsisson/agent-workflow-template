# Customize for your business (walkthrough)

This template keeps the *workflow mechanics* the same, but you should make the language and guardrails match your product.

If you haven’t yet, fill out `docs/00-start-here-walkthrough.md` first.
Optional: use `docs/templates/customization-profile.md` as the fill-in worksheet.

---

## Minimal changes (do these first)

### 1) Update the always-on repo rules

File: `.github/copilot-instructions.md`

Fill in / confirm:
- Product name + stack (1–2 lines)
- “Deploy risk” rule (what happens when merging to `main`?)
- Do-not-touch folders (examples: `legacy/`, `vendor/`, `generated/`)
- Secrets rules (examples: “never edit `.env`”, “don’t paste tokens”)

Keep this file short. It should feel like a guardrail list, not a wiki.

### 2) Make the agents speak your domain

Files: `.github/agents/*.agent.md`

Make the smallest edits that align the agents to your world:
- Update the `description` to mention your product and common task types.
- Keep the roles as-is unless you know you need different ones.

Rule of thumb: the only thing you should “rewrite” here is the *trigger language*.

### 3) Replace the source-of-truth docs (only what you really use)

Files:
- `team/shared/knowledge/*`
- `planning/docs/*`

Keep only what your team will actually follow. “Locked decisions” should be rare.

---

## Verify the workflow (quick self-test)

In Copilot Chat, use Raegan:
- “Propose a plan for a tiny safe change, then produce a Handoff Packet for Andy.”

You should see:
- A clear plan
- A compact Handoff Packet
- A handoff button you can click (approval-based)

---

## Suggested baseline workflow (recommended)

Keep this unless you have a concrete reason to change it:

- Raegan Raven — Architect (plan/routing + Handoff Packet)
- Andy Ant — Implementer (minimal PR-sized code changes)
- Mona Mole — Shipper (tests, commit/push, open PR)
- Copilot PR review (first pass)
- Raegan Raven decision (refactor now vs keep going)
- Mila Meerkat — Master Reviewer (final gate)

---

## Optional upgrades (add only when it hurts not to)

Add one role at a time:

- Security reviewer (when auth/secrets/infra risk is frequent)
- Compliance/privacy reviewer (when audits/regulations exist)
- Infrastructure/DevOps (when CI/CD or IaC dominates)
- QA/test engineer (when regressions are frequent)

Keep the roster small until specialization clearly pays for itself.
