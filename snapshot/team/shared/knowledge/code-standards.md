# Code Standards

## General
- Write clear, readable code over clever code
- Add docstrings or comments for complex or non-obvious code paths
- No magic numbers; use named constants
- Keep functions under about 50 lines when practical; if longer, decompose
- Prefer small, composable helpers over giant route handlers or scripts

## Git
- Branch naming: `feat/`, `fix/`, `chore/`, `data/` prefixes
- Commit messages: imperative mood, 72 characters or fewer in the subject line
- One logical change per commit

## Project Structure
- Use `.env` for secrets, never commit them
- Keep a `Makefile` or `justfile` for common commands when the project benefits from it
- Every project area should have a short README explaining what it does, how to run it, and how to test it

## Error Handling
- Fail loud in dev, fail graceful in prod
- Log errors with context about what was attempted and what input caused it
- Never swallow exceptions silently
- If a fallback is intentional, document why the fallback exists

## Testing
- Test the behavior, not the implementation
- Name tests `test_<what>_<condition>_<expected>` when that naming pattern helps clarity
- Minimum: happy path plus one failure path per meaningful unit
- In this repo, prioritize tests around imports, scoping, and data-shaping logic
