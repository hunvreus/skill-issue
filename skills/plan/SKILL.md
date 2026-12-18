---
name: plan
description: Turn a feature request or technical proposal into an agreed scope, design and verification plan. Use when asked to plan, weigh approaches or clarify requirements before implementation.
---

# Plan

## Workflow

1. Separate the requested outcome from the proposed mechanism. Identify the fact most likely to change the design and check it against the project. Before proposing a cache, for example, verify that repeated reads account for the delay.
2. Compare viable options against the same success case and constraints. Include existing configuration or removing a step when either could solve the problem. Recommend the smallest viable change and state what evidence would favor another option.
3. Identify the first step that makes reversal costly, such as publishing a contract or deleting data. Put the cheapest check of any unresolved assumption before that step. Distinguish what a rollback restores from what needs a migration or repair.
4. State exclusions and order independently testable steps by dependency. Give each an observable acceptance check.

## Guardrails

Respect agreed scope. Ask only about unresolved choices that materially change the plan. For planning alone, return the proposal in chat and leave files and trackers untouched.
