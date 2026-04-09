# Agent Workflow Template (Portable)

This folder is a **portable template** for the agent roles + development workflow we built in this repo, intended to be copied into another company’s codebase.

## What this is

- A reusable **agent workflow** (Raegan Raven → Andy Ant → Mona Mole → Mila Meerkat)
- Workspace-level Copilot agent configs (`.github/agents/*.agent.md`)
- Supporting docs + CLI scripts
- A **snapshot** of the current configuration from this repo (see `snapshot/`)

## What this is NOT

- This is **not** the finance app.
- It does **not** include application source code.
- It does **not** include secrets or `.env` files.

## Quickstart

1. Update the snapshot from the current repo state:
   - PowerShell: `scripts/sync_from_repo.ps1`
2. Validate the snapshot:
   - PowerShell: `scripts/validate_snapshot.ps1`
3. Copy `snapshot/` into a new repo root.
4. In VS Code, run **Developer: Reload Window** to refresh custom agents.

If you want a guided setup where you fill in answers (product, roles, guardrails), start here:
- `docs/00-start-here-walkthrough.md`

If you are adopting this template in your own repo, choose an onboarding depth:
- `docs/08-adoption-paths.md`

## IP / Control notes

- A container can help standardize the tooling and reduce "works on my machine" issues.
- It does **not** by itself prevent code from being sent to a hosted model.
- If your friend’s company needs strict IP controls, decide upfront:
  - Which assistant(s) are allowed (Copilot/Claude/ChatGPT)
  - Which repos can be used with cloud models
  - Whether to use local models / offline workflows for sensitive code

## Docs

- `docs/00-start-here-walkthrough.md`
- `docs/01-quickstart.md`
- `docs/02-customize-for-your-business.md`
- `docs/03-workflow.md`
- `docs/04-container.md`
- `docs/05-troubleshooting.md`
- `docs/06-setup-checklist.md`
- `docs/07-versioning-and-releases.md`
- `docs/08-adoption-paths.md`
- `docs/templates/customization-profile.md`

## Public maintenance docs

- `CONTRIBUTING.md`
- `CHANGELOG.md`
