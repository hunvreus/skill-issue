---
name: review
description: Review a diff, pull request or local changes for correctness, regressions, security, performance and unnecessary complexity. Use for general or focused code reviews.
---

# Review

## Workflow

1. Establish intent, base revision and scope. Include untracked files for local work.
2. Check behavior against requirements, then repository rules. Trace changed contracts through callers, stored data and queued jobs. Check older deployed clients and mixed versions during rollout. Check tests and user-facing docs.
3. Test suspected regressions on isolated copies of base and candidate. Never stash or switch the user’s checkout. If impractical, cite the code path and assumptions.
4. Respect the requested focus. Load relevant checks for [security](references/security.md), [performance](references/performance.md) or [maintainability](references/maintainability.md).

## Output

Order findings by impact. Give file and line, trigger, consequence, reproducible evidence and smallest useful fix. Separate hypotheses. State verification gaps even when clear.

## Guardrails

Skip style preferences and unrelated existing issues. Leave source and PRs untouched unless asked.
