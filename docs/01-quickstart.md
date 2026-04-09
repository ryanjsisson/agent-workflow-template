# Quickstart (CLI-first)

If you want the guided “fill in your answers” setup, start with:
- `docs/00-start-here-walkthrough.md`

If you want a path by effort level (minimal vs advanced), see:
- `docs/08-adoption-paths.md`

This page is the fastest install path.

## Install into a new repo (copy the snapshot)

If this template is published publicly, prefer adopting from a tagged release (for example `v1.2.0`) instead of moving `main`.

1. Create a new repo folder (example):
   - `mkdir my-friend-company-agents`
2. Copy the snapshot contents into that repo root:
   - `Copy-Item -Recurse -Force snapshot\* ..\..\..\my-friend-company-agents\`
3. Open the new repo in VS Code.
4. Run **Developer: Reload Window**.
5. Open Copilot Chat → choose **Raegan Raven — Architect**.

Next: do the minimal customization checklist in `docs/02-customize-for-your-business.md`.
You can also pre-fill your decisions with `docs/templates/customization-profile.md`.

## Re-snapshot after you change the agents (in this repo)

Any time you update the agent configs here and want to refresh the portable snapshot:

- Run: `scripts/sync_from_repo.ps1`
- Then: `scripts/validate_snapshot.ps1`
