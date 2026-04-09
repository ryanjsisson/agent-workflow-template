# Container notes (optional)

Do this only after the basic workflow works end-to-end.
If you haven’t installed the template into a target repo yet, start with:
- `docs/00-start-here-walkthrough.md`

If your friend wants maximum control over the local toolchain, containerizing the *template tooling* can help.

Important: using cloud-hosted LLMs still sends prompts/code to a provider. A container does not change that.

## Minimal approach

Use Docker to run validation tools consistently (YAML/frontmatter checks, snapshot sanity).

### Build

From inside `agent-workflow-template/`:

- `docker build -t agent-workflow-template:local -f tools/Dockerfile .`

### Run validation

- `docker run --rm -v ${PWD}:/work agent-workflow-template:local python tools/validate_agent_frontmatter.py snapshot/.github/agents`

(You can extend this to add linting or other checks.)
