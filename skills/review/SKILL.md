---
name: review
description: Review a diff, pull request or local changes for correctness, regressions, security, performance and unnecessary complexity. Use for general or focused code reviews.
---

# Review

## Workflow

1. Establish intent, base revision and scope. Include untracked files for local work. Check requirements and project rules separately.
2. Trace changed contracts beyond direct callers. Check whether old clients, stored records or queued jobs can reach new code during rollout, and whether old code can read new writes after rollback.
3. For multi-step writes, trace a failure after the first durable change. What remains visible if the next step fails? If the response is lost after success, can a retry duplicate the effect?
4. Test the assumption that matters most to the verdict. If safety depends on uniqueness, for example, verify where concurrent writes are constrained. Compare suspected regressions on isolated copies of base and candidate. If impractical, cite the code path and unverified assumption.
5. Load only relevant checks for [security](references/security.md), [performance](references/performance.md) or [maintainability](references/maintainability.md).

## Output

Order findings by impact. Give file and line, trigger, consequence, reproducible evidence and smallest useful fix. Separate hypotheses. State verification gaps even when clear.

## Guardrails

Never stash or switch the user’s checkout. Skip style preferences and unrelated existing issues. Leave source and PRs untouched unless asked.
