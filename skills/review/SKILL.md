---
name: review
description: Review a diff, pull request or local changes for correctness, regressions, security, performance and unnecessary complexity. Use for general or focused code reviews.
---

# Review

## Workflow

1. Identify the intended behavior, comparison base and scope. Include untracked files when reviewing local work.
2. Check requirements and regressions first. Trace changed contracts through callers, tests and user-facing docs. Separately check repository rules.
3. Load only relevant checks for [security](references/security.md), [performance](references/performance.md) or [maintainability](references/maintainability.md). Honor a narrower requested focus.

## Output

Lead with actionable findings ordered by impact. Give the file and line, triggering scenario, consequence and smallest useful fix. Separate confirmed defects from open questions. If clear, say so. State what you verified and what remains untested.

## Guardrails

Skip style preferences and unrelated pre-existing issues. Keep the review local and read-only unless the user requests fixes or posting.
