# AI Dev Team

Specialized AI agents, each scoped to a discipline so no single agent has to hold everything in its head.

```mermaid
flowchart LR
    Ryan[Ryan<br/>Product Owner] --> Architect[Raegan Raven<br/>Architect]
    Architect --> Benji[Benji Beaver<br/>Data Engineer]
    Architect --> Oscar[Oscar Octopus<br/>Backend Developer]
    Architect --> Percy[Percy Peacock<br/>Frontend Developer]

    %% Copilot custom agents also include:
    %% Andy Ant (Implementer), Mona Mole (Shipper), Mila Meerkat (Master Reviewer)
```

| Agent | Directory | Role |
|-------|-----------|------|
| Architect | `Architect - System Architect` | Routing, planning, guardrails, handoffs |
| Implementation | `Implementation - Code Pusher` | Minimal diff implementation + verification + shipping |
| Benji Beaver 🪵 | `Benji Beaver - Data Engineer` | Data pipelines, modeling, SQL, durable truth |
| Oscar Octopus 🐙 | `Oscar Octopus - Backend Developer` | Flask routes/services, auth, Supabase write paths |
| Percy Peacock 🦚 | `Percy Peacock - Frontend Developer` | Jinja templates, vanilla JS, layout/UX/accessibility |

## Usage

Point your AI coding tool at the relevant agent directory. Each agent has:

- `README.md`: system prompt / persona definition
- `commands/`: reusable prompt templates for common tasks
- `knowledge/`: reference docs, conventions, cheat sheets
- `skills/`: deeper guides for specific technologies

The `shared/` directory contains cross-cutting standards all agents follow.

For repo-specific grounding, start with:
- `team/shared/knowledge/project-context.md`
- `team/shared/knowledge/architecture-decisions.md`
- `team/shared/knowledge/supabase-patterns.md`
- `team/shared/knowledge/workflow.md`
- `planning/docs/`

Treat the shared knowledge files as canonical. Agent READMEs should point to them rather than duplicating the same rules.

Use the named agents in conversation and handoffs. Example: "give this to Percy" or "ask Oscar to review the route changes."

PR reviews are typically handled by your tool's built-in PR reviewer, not a custom review agent.

## Quick Routing

- Need import logic, schemas, SQL, or source-of-truth rules? Give it to Benji.
- Need routes, services, Supabase writes, or auth boundaries? Give it to Oscar.
- Need templates, interaction flow, dashboard clarity, or styling? Give it to Percy.

## Principles

1. Scoped context: each agent only loads what it needs
2. Composable: agents can reference `shared/` for common ground
3. Repo-aware: prompts should match the actual app, not a generic template
4. Canonical by default: architecture and workflow rules live in shared docs first
5. Evolving: add commands, knowledge, and skills as the team learns
