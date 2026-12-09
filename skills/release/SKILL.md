---
name: release
description: Prepare, validate, document, tag, or publish a software release. Use when the user asks to cut a release, prepare release notes, update changelog, bump a version, create a tag, or validate release readiness.
---

# Release

## Workflow

1. **Identify the target**. Read the repository's release instructions (often `RELEASE.md`) and publishing workflow. Identify the version, branch or package, and whether this is a dry run or a publish.
2. **Review changes**. Commits, PRs, and changelog entries since the last tag.
3. **Validate**. Tests, typecheck, build, packaging, and migrations as relevant.
4. **Bump consistently**. Keep the version consistent across manifests, lockfiles, changelog and generated metadata. Use the exact tag format the publishing workflow expects, including any required prefix.
5. **Draft notes**. Changelog and release notes in the repo's existing format.
6. **Stop before publishing**. Summarize version, tag, validation results, changed files, and the notes draft.
7. **Publish on approval**. Tag, push, and publish per repo conventions.

## Guardrails

- Get explicit approval before creating or pushing tags, pushing release commits, publishing, or deploying.
- Do not guess the version bump or release notes format; infer from repo conventions or ask.
- Report failed or skipped checks; never hide them.
