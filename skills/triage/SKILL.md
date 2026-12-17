---
name: triage
description: Triage a bug report, support request or security report by verifying affected versions, severity and next steps. Use for issue intake and backlog decisions.
---

# Triage

## Workflow

1. Extract expected behavior, observed behavior, environment and reported version. Check duplicates, linked fixes and the project's support policy.
2. Verify the smallest safe reproduction on the reported version, latest supported release and default branch where possible. Record each as reproduced, unaffected or unverified. A merged fix may still be unreleased.
3. Assess severity by impact, reach and workarounds. Use the project's priority and label conventions. Recommend a fix, investigation, request for specific evidence, duplicate link or closure.

## Output

Summarize evidence by version, remaining unknowns and the next action. Draft a response using the tracker's template when available.

## Guardrails

Keep security reports private. Leave posting, labeling, closing and implementation to explicit requests. Hand off live incident diagnosis to `investigate` if available.
