# Contributing

Thanks for helping improve this template.

This repository is a public workflow scaffold. Changes should keep adoption simple for new teams and avoid leaking app-specific assumptions.

## What belongs here

- Agent workflow templates and guardrails
- Setup guides, walkthroughs, and troubleshooting docs
- Snapshot tooling and validation scripts
- Public examples that are safe to reuse

## What does not belong here

- Private customer data
- Secrets, tokens, or `.env` values
- Product-specific runtime code from private repos

## Quick contribution flow

1. Create a branch for your change.
2. Keep changes focused and easy to review.
3. If you changed agent files or instructions, refresh the snapshot:
   - `scripts/sync_from_repo.ps1`
   - `scripts/validate_snapshot.ps1`
4. Update `CHANGELOG.md` under `Unreleased`.
5. Open a PR with:
   - what changed
   - why it changed
   - how adopters are impacted

## PR checklist

- [ ] Docs are accurate and consistent
- [ ] Snapshot validates successfully
- [ ] Breaking changes are called out clearly
- [ ] `CHANGELOG.md` updated
- [ ] Examples use generic, reusable language

## Versioning policy

This template uses semantic versioning (`MAJOR.MINOR.PATCH`).

- MAJOR: breaking workflow/layout changes for adopters
- MINOR: backward-compatible additions (new docs, optional roles, extra examples)
- PATCH: fixes and clarifications with no adoption breakage

See `docs/07-versioning-and-releases.md` for release steps.

## Style guide for docs

- Prefer short sections and clear checklists.
- Use product-agnostic wording.
- Show defaults first, then optional upgrades.
- Explain migration impact when changing established paths.
