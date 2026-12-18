---
name: overhaul
description: Only on explicit request, plan and execute a broad cleanup, modernization or refactor across a repository or subsystem.
---

# Overhaul

## Workflow

1. Agree on goals, exclusions and permitted behavior changes. Run available tests, typecheck, lint and build. Record existing failures.
2. For architecture changes, trace a recent change across modules. If several places had to agree on one rule, identify who should own it. Keep similar code separate when different requirements drive each copy.
3. Test a proposed abstraction by describing its removal. If callers would inherit validation, ordering or recovery logic, preserve that boundary. If removal only shortens a forwarding chain, consider inlining. Show which edits the next comparable change would avoid.
4. Rank issues by impact, risk and confidence. Propose one concern per chunk with a check and a safe stopping point. Migrate callers before removing an old interface. Account for consumers outside the repo.
5. Get plan approval before broad edits. Ask whether to check in after each chunk or report at the end.
6. Validate each chunk before continuing. Update affected docs. Pause on new failures, increased risk or a change of plan. Rerun baseline checks at the end and report behavior changes, remaining risks and follow-ups.

## Guardrails

Preserve behavior unless changes are approved. Ask before removing potentially intentional APIs, config, migrations or docs. Tie performance work to a measurement or a stated hypothesis.
