# Workflow (approval-based handoffs)

This workflow is designed to be easy to drive as a human:

- Raegan proposes the plan and produces a **Handoff Packet**
- You approve the next step
- Andy implements
- Mona ships and opens a PR
- Reviews happen, then Mila is the final gate

---

## Who does what (responsibility chart)

**Raegan Raven — Architect**
- Owns: scope, sequencing, risk awareness, “what’s next”
- Outputs: a plan + a **Handoff Packet**
- Does NOT: do big implementations without approval

**Andy Ant — Implementer**
- Owns: making the code change as described
- Outputs: working code + a tight recap + next handoff
- Does NOT: expand scope or redesign the product

**Mona Mole — Shipper**
- Owns: tests, git hygiene, commit/push, opening PR
- Outputs: PR URL/number + what was run + what changed

**Copilot PR review**
- Owns: first-pass review in the PR UI

**Mila Meerkat — Master Reviewer**
- Owns: final approval gate
- Outputs: “SHIP IT” or “BACK TO IMPLEMENTER”, with concrete reasons

---

## The intended flow (step-by-step)

1. **Raegan Raven — Architect**
   - Reads enough context to understand the task
   - Produces a plan + a compact **Handoff Packet**
   - You explicitly approve the next step via handoff button

2. **Andy Ant — Implementer**
   - Implements the approved plan with minimal PR-sized changes
   - Ends with one clear next-step handoff button

3. **Mona Mole — Shipper**
   - Runs git hygiene + relevant tests
   - Commits + pushes
   - Opens (or confirms) a PR and reports PR number/URL

4. **Copilot PR review** (built-in)
   - First-pass review in VS Code PR UI

5. **Raegan Raven decision**
   - Decide refactor now vs keep going

6. **Mila Meerkat — Master Reviewer**
   - Final “SHIP IT” vs “BACK TO IMPLEMENTER” gate

---

## What a “good” Handoff Packet looks like

It should be short and include:
- Goal
- Constraints/guardrails
- Files likely to change
- Acceptance criteria
- Exact next step for the next agent

Why: handoffs don’t guarantee a new chat thread. The packet makes the work portable.

---

## Copy/paste prompt to start a new repo

Use this with Raegan in a fresh repo:

- “We are building: <one sentence product>. Please propose a minimal plan for a small safe change, then produce a Handoff Packet for Andy.”
