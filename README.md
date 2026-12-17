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

| Skill                                            | When to use it                                                                  |
| ------------------------------------------------ | ------------------------------------------------------------------------------- |
| [deploy](skills/deploy/SKILL.md)                 | Set up a deployment or check whether an app is ready to deploy.                 |
| [investigate](skills/investigate/SKILL.md)       | Trace a production or staging issue using logs, metrics and deployment history. |
| [overhaul](skills/overhaul/SKILL.md)             | Plan and carry out a larger change across a repository or subsystem.            |
| [release](skills/release/SKILL.md)               | Prepare, verify and publish a release with approval.                            |
| [second-opinion](skills/second-opinion/SKILL.md) | Ask another local AI CLI to review a proposal and weigh its feedback.           |
| [setup](skills/setup/SKILL.md)                   | Create or refresh project instructions from the repository.                    |

## Templates

Run `$setup` in a project or use the [template guide](templates/README.md) to adapt [AGENTS.md](templates/AGENTS.md) by hand. Add [ARCHITECTURE.md](templates/ARCHITECTURE.md) or [RELEASE.md](templates/RELEASE.md) only when the project needs them. The guide includes a full-stack TypeScript example.

## License

[MIT](LICENSE)
