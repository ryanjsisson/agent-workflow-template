# Setup checklist (printable)

Use this to confirm the workflow is installed and working.

---

## A) Installed correctly

- [ ] Adopted from a tagged release (recommended), not moving `main`
- [ ] Target repo contains `.github/agents/*.agent.md`
- [ ] Target repo contains `.github/copilot-instructions.md`
- [ ] In VS Code, ran **Developer: Reload Window**
- [ ] In Copilot Chat, you can select **Raegan Raven — Architect**
- [ ] Handoff buttons appear (at least Raegan → Andy)

---

## B) Customized minimally (no overwork)

- [ ] Completed `docs/templates/customization-profile.md` (or equivalent notes)
- [ ] `.github/copilot-instructions.md` updated for:
  - [ ] product name / stack
  - [ ] deploy risk rule (what happens on merge to `main`)
  - [ ] do-not-touch folders
  - [ ] secrets rules (ex: never edit `.env`)

- [ ] `.github/agents/*.agent.md` updated so descriptions mention:
  - [ ] your product domain
  - [ ] your most common task types

- [ ] `team/shared/knowledge/` trimmed to only “true + used” docs

---

## C) Workflow ran once end-to-end

- [ ] Raegan produced:
  - [ ] a plan
  - [ ] a compact Handoff Packet

- [ ] Andy implemented a tiny safe change:
  - [ ] change was PR-sized
  - [ ] no scope creep

- [ ] Mona shipped:
  - [ ] ran relevant tests (or documented why none)
  - [ ] commit + push happened
  - [ ] PR URL/number provided

- [ ] PR review happened (Copilot PR review in UI)
- [ ] Mila gave a final gate result:
  - [ ] SHIP IT, or
  - [ ] BACK TO IMPLEMENTER (with concrete reasons)

---

## D) Optional (only if needed)

- [ ] Snapshot tooling used (if you maintain the template):
  - [ ] `scripts/sync_from_repo.ps1`
  - [ ] `scripts/validate_snapshot.ps1`

- [ ] Containerized validation used (if desired):
  - [ ] built `tools/Dockerfile`
  - [ ] ran validator in container

- [ ] IP policy decided (if sensitive):
  - [ ] which assistant(s) are allowed
  - [ ] which repos are allowed with hosted models
  - [ ] whether local/offline workflows are required
