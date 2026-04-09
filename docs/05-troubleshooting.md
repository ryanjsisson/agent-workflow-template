# Troubleshooting

Use this as a minimal decision tree. Start at the top and stop when the issue is fixed.

---

## 1) Agents not showing up at all

- Confirm the target repo has `.github/agents/*.agent.md`.
- Run **Developer: Reload Window**.
- Open Copilot Chat → **Configure Custom Agents** → confirm the workspace agents are discovered.

## "Unknown agent" / handoff button missing

This usually means the agent definitions were not discovered or failed to parse.

Try:
- **Developer: Reload Window**
- Re-open Copilot Chat
- Check diagnostics (see below)

## "File ... not found" in agent loading

- Copilot resolves Markdown links inside `.agent.md` files.
- Make sure any linked files exist and paths are correct.
- Prefer URL-encoding spaces in Markdown links: `My%20Folder/README.md`.

## Diagnosing customizations

VS Code has a diagnostics view that lists:
- loaded agents
- loaded instructions
- errors

In the Chat view: right-click → **Diagnostics**.

If you see YAML/frontmatter errors:
- Open the `.agent.md` file and fix the frontmatter block
- Avoid tabs; YAML must be spaces-only
