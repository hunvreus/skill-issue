---
name: debug
description: Diagnose a local bug, failing test or performance regression, isolate the cause and verify a requested fix. Use when the failure can be exercised in a controlled environment.
---

# Debug

## Workflow

1. Reduce the failure to a repeatable command and expected result. For intermittent failures, record failure counts across repeated runs under fixed conditions.
2. Predict what would distinguish the leading explanations. Change one variable and rerun. Trace the first divergence until you can explain the symptom.
3. Before fixing, add or identify a regression test and run it on unfixed code. Confirm it fails for the observed reason. If automation is impractical, capture a reproducible failing check.
4. Make the smallest correction. Rerun the same check and adjacent cases. Report the cause, before and after evidence and remaining uncertainty.

## Guardrails

Diagnosis alone leaves source unchanged. If reproduction fails, report the missing evidence and next discriminating check. Keep live incident investigation read-only.
