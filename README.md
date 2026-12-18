# Skill Issue

These are the skills and project instructions I use to develop, release and operate software. I keep them short and focus on decisions an agent can't infer from the code.

- [Skills](#skills) are reusable workflows you can install.
- [Templates](#templates) are starting points you adapt and keep in your own repository.

## Skills

Choose which skills to install with the [skills CLI](https://github.com/vercel-labs/skills).

```sh
npx skills add hunvreus/skill-issue
```

To install every skill for all agents without prompting, append `--all`.

| Skill                                      | When to use it                                                                     |
| ------------------------------------------ | ---------------------------------------------------------------------------------- |
| [consult](skills/consult/SKILL.md)         | Get a second opinion from one or more local AI CLIs.                               |
| [debug](skills/debug/SKILL.md)             | Reproduce a local failure, prove its cause and verify a requested fix.             |
| [deploy](skills/deploy/SKILL.md)           | Set up a deployment or check whether an app is ready to deploy.                    |
| [handoff](skills/handoff/SKILL.md)         | Give another session verified progress, open questions and the next step.          |
| [investigate](skills/investigate/SKILL.md) | Trace a production or staging issue using logs, metrics and deployment history.    |
| [overhaul](skills/overhaul/SKILL.md)       | Plan and carry out a larger change across a repository or subsystem.               |
| [plan](skills/plan/SKILL.md)               | Challenge assumptions and agree on scope, trade-offs and acceptance checks.        |
| [release](skills/release/SKILL.md)         | Inventory outstanding work, confirm scope and publish an approved revision.        |
| [retro](skills/retro/SKILL.md)             | Find preventable mistakes in a session and recommend a targeted change.            |
| [review](skills/review/SKILL.md)           | Review a change against requirements, project rules and relevant risks.            |
| [setup](skills/setup/SKILL.md)             | Create or refresh project instructions from the repository.                        |
| [triage](skills/triage/SKILL.md)           | Verify affected versions, assess severity and recommend what to do about a report. |

### Getting a second opinion

`$consult` replaces `$second-opinion`. Name reviewers with `$consult claude` or `$consult grok and gemini`. Use `$consult all` for every available reviewer among Claude, Codex, Gemini and Grok. Each CLI can send the brief to a paid service. The skill checks availability on each run and asks before choosing an unnamed reviewer.

Optionally keep personal defaults in `~/.config/skill-issue/config.md` on your machine.

```md
## Consult

- Preferred reviewers are Claude and Grok.
- Allow 180 seconds per reviewer.
```

These preferences guide suggestions and never authorize a call. Your current request takes precedence. Keep credentials and installation status out of this file.

## Templates

Run `$setup` in a project or use the [template guide](templates/README.md) to adapt [AGENTS.md](templates/AGENTS.md) by hand. Add [ARCHITECTURE.md](templates/ARCHITECTURE.md) or [RELEASE.md](templates/RELEASE.md) only when the project needs them.

See how the three files fit together in [Proofroom](examples/js-fullstack/AGENTS.md), a fictional TypeScript app for reviewing designs. The example includes its [approval flow](examples/js-fullstack/ARCHITECTURE.md) and [release procedure](examples/js-fullstack/RELEASE.md).

## License

[MIT](LICENSE)
