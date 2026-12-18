---
name: release
description: Only on explicit request, check release readiness, confirm scope, prepare version changes and release notes, or publish an approved revision.
---

# Release

## Workflow

1. Read project instructions and workflows. Identify targets, live revisions and automatic triggers. Use the project preflight and [inventory checklist](references/inventory.md).
2. **Confirm scope.** Present inclusions, exclusions, dependencies and migrations. Get explicit confirmation before preparing changes locally.
3. Follow version and tag conventions. Align manifests, lockfiles, generated metadata and notes. Check tests, types, build, packaging and migrations as applicable.
4. **Confirm publication.** Present changed files, notes, failed or skipped checks and exact revisions. Refresh the inventory. Require separate explicit approval per action, target and revision before tagging, pushing release commits, triggering deployment through a merge, publishing or deploying.
5. Recheck the approved revision before acting. Verify the live revision and critical behavior afterward.

## Guardrails

Stop if scope changes or an unknown could affect what ships, the target or recovery. Report unrelated gaps and why they cannot affect this release. Scope confirmation alone permits local preparation only.
