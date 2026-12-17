---
name: consult
description: Ask Claude, Codex, Gemini or Grok for an independent critique of a plan, change or technical decision when the user requests a second opinion.
---

# Consult

## Workflow

1. Use only named reviewers. `all` requests every available CLI below. If unspecified, ask. Optional preferences in `~/.config/skill-issue/config.md` guide suggestions and timeouts. The request wins.
2. Check `command -v` and `--help` each run. Skip failures. Read only relevant guides for [Claude](references/claude.md), [Codex](references/codex.md), [Gemini](references/gemini.md) or [Grok](references/grok.md).
3. In a fresh `mktemp -d` per reviewer, write `proposal.md` with constraints, questions and minimal evidence. Require text-only feedback without tools or delegation. Run there with a hard timeout (default 180 seconds). Save `feedback.md`.
4. Verify claims independently. Report reviewers, file paths, skips, sanitized failures, what you accept or reject and why.

## Guardrails

Calls may cost money and send data externally. Exclude secrets, customer data and repository access. Skip unsafe configurations. Never cache availability. Get approval before substituting reviewers or retrying.
