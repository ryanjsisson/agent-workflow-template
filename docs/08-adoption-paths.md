# Adoption paths

Choose one path based on urgency and team maturity.

## Path A: Minimal (15 minutes)

Use this when you want a fast proof that the workflow runs.

1. Copy `snapshot/` into your repo root.
2. Reload VS Code.
3. Edit only:
   - `.github/copilot-instructions.md`
   - `.github/agents/*.agent.md` descriptions
4. Run one dry run:
   - Raegan plan + handoff
   - Andy tiny implementation
   - Mona ship
   - Mila final gate

Success criteria:
- Agents load
- Handoff works
- One tiny PR completes end-to-end

## Path B: Standard (half day)

Use this when you are onboarding a small team.

Includes Path A plus:

1. Complete `docs/templates/customization-profile.md`.
2. Trim `team/shared/knowledge/` to canonical docs only.
3. Add your repo-specific do-not-touch and deploy-risk rules.
4. Run 2-3 representative tasks through the workflow.

Success criteria:
- Team can route tasks consistently
- Guardrails are understood
- Most common task types are covered

## Path C: Advanced (1-2 days)

Use this when security/compliance or complex delivery workflows are required.

Includes Path B plus:

1. Add specialized reviewer roles only where needed.
2. Add policy checks, stronger PR templates, and release gates.
3. Containerize validation for reproducibility.
4. Document migration and version pinning strategy.

Success criteria:
- Clear ownership boundaries
- Repeatable release behavior
- Controlled risk for sensitive changes
