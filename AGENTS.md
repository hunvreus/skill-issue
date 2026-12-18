# Agent Rules

## Communication

- Keep responses concise, technical, and direct.
- State uncertainty and scope limits explicitly.

## Repository

- This repo contains reusable agent skills and agent instruction templates.
- Keep skills concise, composable, and focused on just-in-time engineering workflows.
- Do not add app-specific framework rules to the root `AGENTS.md`.

Run `ruby scripts/check.rb` to check skill metadata, README coverage and local Markdown paths. It skips anchors and workflow behavior.

## Skills

- Each skill lives in `skills/<name>/`.
- Keep `SKILL.md` frontmatter to `name` and `description`.
- Prefer this body shape:

```md
# Verb

## Workflow
## Output
## Guardrails
```

- Keep approval gates, personal conventions and tool mechanics a strong model could miss. Capture engineering judgment by naming a failure mode and the evidence that changes the decision. Skip generic steps.
- `Output` is optional. Use it only when a specific report shape matters.
- Set `allow_implicit_invocation: false` in `agents/openai.yaml` for skills that should run only when explicitly requested.
- Update `README.md` when adding, removing, or renaming skills.
- Keep `agents/openai.yaml` aligned with the skill.

## Templates

- Follow the [template guide](templates/README.md) when editing examples. Keep instructions for adapting a template in that guide.
- Keep reusable templates directly under `templates/`. Keep complete project examples in `examples/<stack>/` and link them from the template guide.
- Keep skills usable when installed individually. Project guides hold local decisions and recovery instructions.
