---
name: consult
description: Only on explicit request, ask Claude, Codex, Gemini or Grok for a second opinion on a proposal, change or technical decision.
---

# Consult

## Workflow

1. Use named reviewers only. `all` requests every available CLI below. If unspecified, ask. Optional `~/.config/skill-issue/config.md` preferences guide suggestions and timeouts.
2. Read relevant guides for [Claude](references/claude.md), [Codex](references/codex.md), [Gemini](references/gemini.md) or [Grok](references/grok.md). Check `command -v` and local help each run. Skip the reviewer if a required flag is unsupported or isolation cannot be verified.
3. In a fresh `mktemp -d` per reviewer, write `proposal.md` with the same constraints, questions and minimal evidence. Keep other reviewers’ answers out of the brief. Require text-only feedback without tools or delegation. Run there with a hard timeout (default 180 seconds). Save `feedback.md`.
4. Verify claims independently. When reviewers disagree, identify the assumption behind each answer and test it against the project. For competing trade-offs, use the user’s priorities. If evidence is inconclusive, state what would settle it.
5. Report file paths, reviewers, skips, sanitized failures and decisions with reasons.

## Guardrails

Calls may cost money and send data externally. Exclude secrets, customer data and repository access. Never cache availability. Get approval before substitutions or retries.
