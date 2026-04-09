# Versioning and releases

This repository is a public template. Adopters need stable tags and clear upgrade notes.

## Versioning rules

Use semantic versioning: `MAJOR.MINOR.PATCH`.

- MAJOR: breaking changes to file layout, role flow, or required adoption steps
- MINOR: new docs, new optional roles, new non-breaking guidance
- PATCH: typo fixes, clarifications, and non-breaking script improvements

## Release checklist

1. Confirm snapshot is up to date:
   - `scripts/sync_from_repo.ps1`
   - `scripts/validate_snapshot.ps1`
2. Ensure docs reference current paths.
3. Move key `Unreleased` notes in `CHANGELOG.md` into a new version section.
4. Commit and merge.
5. Create a tag: `vX.Y.Z`.
6. Publish release notes with:
   - summary
   - who is impacted
   - upgrade steps (if needed)

## Breaking change policy

If a change requires adopters to move, rename, or delete files, it is breaking.

For breaking releases, include a migration section with:

- old path/pattern
- new path/pattern
- exact commands or manual steps
- expected verification result

## Guidance for adopters

When copying this template into another repo, prefer a tagged release instead of `main`.

- Good: copy from `v1.2.0`
- Risky: copy from moving `main` when your team needs stability
