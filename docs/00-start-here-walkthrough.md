# Start Here — Walkthrough (fill this in)

This is a minimal, step-by-step setup guide for copying this agent workflow into **your** repo.

You will:
- Fill in a few answers about your product and risk profile
- Copy the template snapshot into your repo
- Make 2–3 small edits so the agents speak your domain
- Run one dry-run task to prove the workflow works

If you want the fastest “just install it” path, skip to **Step 4**.

---

## Step 1 — Product + constraints (your answers)

Fill these in (copy/paste into a scratch doc if you prefer):

Optional shortcut: use `docs/templates/customization-profile.md` as your fill-in form.

- Company / org name:
- Product name:
- Product in one sentence:
- Primary users (who uses it?):
- Primary risks (check any that apply):
  - [ ] Deploying from `main` is risky (prod auto-deploy)
  - [ ] Regulated / compliance-heavy (PII/PHI/PCI/etc.)
  - [ ] Sensitive IP (must limit what goes to hosted models)
  - [ ] Security-critical (authn/authz, secrets, infra)
  - [ ] Data correctness is critical (finance/medical/reporting)

- Repo languages / stack (example: Python + Flask + Postgres):
- Hosting / deployment (example: Fly.io / Kubernetes / AWS):

---

## Step 1.5 — Pick your adoption path

Choose one:

- Minimal (15 min) for a fast proof it runs
- Standard (half day) for team onboarding
- Advanced (1–2 days) for security/compliance-heavy orgs

Reference:
- `docs/08-adoption-paths.md`

---

## Step 2 — Choose your roles (minimal first)

Start with **4 roles** unless you already know you need more:

1. **Raegan Raven — Architect**
   - Owns the plan, scope, and “what happens next”
   - Produces a **Handoff Packet** so work can continue in a new chat

2. **Andy Ant — Implementer**
   - Makes the code change (small, PR-sized)
   - Doesn’t expand scope; follows the approved plan

3. **Mona Mole — Shipper**
   - Runs tests + git hygiene
   - Commits/pushes and opens (or confirms) the PR

4. **Mila Meerkat — Master Reviewer**
   - Final gate: Ship it vs send back

### Optional roles (add only when it hurts not to)

Add *one at a time* when needed:

- **Security / Compliance** reviewer
  - Add when: regulated data, audits, strict approvals
- **DevOps / Infra** specialist
  - Add when: heavy CI/CD, Kubernetes, Terraform, secrets rotation
- **Data Engineer**
  - Add when: pipelines, imports, schemas, warehouse patterns
- **Backend / Frontend specialists**
  - Add when: the repo is large and work frequently spans UI vs API

---

## Step 3 — Guardrails (your repo rules)

These become the always-on rules in `.github/copilot-instructions.md`.

Fill in:

- Do-not-touch folders (examples: `legacy/`, `workspace/`, `vendor/`):
- Secrets rule (examples: “never edit `.env`”, “never print tokens”, etc.):
- Deploy risk rule (examples: “merging to `main` deploys to prod”):
- Data source-of-truth rule (examples: “truth lives in Postgres”, “cache is stale”):

Minimal default (edit to match your environment):
- Never edit `.env`.
- Keep changes PR-sized and focused.
- If `main` deploys, confirm intent before merging.

---

## Step 4 — Install into a new repo (10 minutes)

1. Create/open your target repo.
2. Copy the snapshot **into the target repo root**:
   - From this template folder, copy everything under `snapshot/` into the other repo.
3. Open the target repo in VS Code.
4. Run **Developer: Reload Window**.
5. In Copilot Chat, select **Raegan Raven — Architect**.

If something doesn’t show up, see `docs/05-troubleshooting.md`.

---

## Step 5 — Make the three first edits

In the target repo:

1. Edit `.github/copilot-instructions.md`
   - Replace any finance-specific guardrails with your answers from Step 3.

2. Edit `.github/agents/*.agent.md`
   - Update descriptions so they mention your product domain (from Step 1).
   - Keep the workflow structure; change only the triggers and wording.

3. Edit `team/shared/knowledge/` docs
   - Keep them short.
   - Only include “locked decisions” that are actually true for your org.

---

## Step 6 — Dry run (prove it works)

In Copilot Chat (Raegan):

- Prompt:
  - “We are building: <product sentence>. Please propose a plan to add a tiny README update, and produce a Handoff Packet for Andy.”

Then:
- Click the handoff to Andy (or paste the Handoff Packet into a new chat with Andy).
- Have Andy make the small change.
- Hand off to Mona to run tests + open PR.
- Do the PR review + Mila final gate.

---

## Step 7 — How to extend later (options)

Once the basics feel solid, common upgrades are:

- Add a security/compliance reviewer agent
- Add a lightweight checklist to PR template (risk + tests)
- Add containerized validation (see `docs/04-container.md`)
- Add repo-specific file instructions under `.github/instructions/`

Stop when it feels like overhead.

---

## Setup checklist (quick verification)

Use this one-pager to confirm you didn’t miss anything:
- `docs/06-setup-checklist.md`
