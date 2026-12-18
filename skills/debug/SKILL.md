---
name: debug
description: Diagnose a local bug, failing test or performance regression, isolate the cause and verify a requested fix. Use when the failure can be exercised in a controlled environment.
---

# Debug

## Workflow

1. Reproduce the symptom on unfixed code. Confirm the check fails for the reported reason. For intermittent failures, record failure and attempt counts under fixed conditions. For slowdowns, compare the same workload against a known baseline.
2. Pick an observation that competing explanations predict differently. Inspect actual state at that boundary or vary one input. Trace the first divergence from expected behavior.
3. Before adding a guard, decide whether the failing state is valid. A missing user may be normal on a public route. On a protected route, trace how the request passed authentication. Check sibling paths for the same fault.
4. For a requested fix, prefer a regression test through the affected interface. If mocks would bypass the fault, use a focused script or real interaction instead. Rerun the failing check and adjacent cases. Report before and after evidence, cause and remaining uncertainty.
5. If diagnosis required temporary instrumentation, suggest the smallest safe signal that would have exposed the fault sooner.

## Guardrails

Edit source or tests only for a requested fix. Never weaken assertions to make a fix pass. If reproduction fails, report the missing evidence and next discriminating check. Keep live incident investigation read-only.
