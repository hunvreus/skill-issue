# Skill Issue

I use these skills and [agent instruction templates](./templates/README.md) to develop, release and operate software.

Agents know a lot but often need better defaults. They don't need to be micromanaged or forced into rigid processes; they just need a nudge in the right direction.

These skills try to do just that:

- They are concise and composable.
- They describe the shape of work, not every implementation detail.
- They leave judgment with the agent unless the task has known failure modes.
- They stay discrete instead of trying to become a full development lifecycle.

## Quickstart

Use the `skills` CLI to install reusable workflows. Adapt the [templates](./templates/README.md) separately for each repository.

Install the repo:

```sh
npx skills add hunvreus/skill-issue
```

Install every skill without prompting:

```sh
npx skills add hunvreus/skill-issue --all
```

## Skills

- [`deploy`](./skills/deploy/SKILL.md): set up or validate app deployment.
- [`investigate`](./skills/investigate/SKILL.md): investigate live app or deployment issues.
- [`overhaul`](./skills/overhaul/SKILL.md): plan and run cautious multi-step codebase improvement.
- [`release`](./skills/release/SKILL.md): prepare and validate releases.
- [`second-opinion`](./skills/second-opinion/SKILL.md): ask another local AI CLI to critique a proposal.

## Agent instructions

[How to write AGENTS.md](./templates/README.md) covers which rules to include, what to automate and when to link a separate guide.

The [full-stack TypeScript template](./templates/fullstack-js/AGENTS.md) uses React, shadcn/ui, Drizzle, Vitest and Playwright. Adapt its paths and commands to your project.

## License

[MIT](./LICENSE)
