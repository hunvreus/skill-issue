# Project instructions

Start with [AGENTS.md](AGENTS.md). Copy it into the project, replace the `{{placeholders}}` with verified facts and remove unused sections and links. Or run the [setup skill](../skills/setup/SKILL.md) in the target repository.

| File | Keep it when |
| --- | --- |
| [AGENTS.md](AGENTS.md) | A local rule changes how someone should approach a task. |
| [ARCHITECTURE.md](ARCHITECTURE.md) | A boundary, compatibility constraint or decision needs an explanation. |
| [RELEASE.md](RELEASE.md) | Publishing order, verification or recovery requires knowledge missing from the automation. |

Use existing equivalents. Link each guide from the relevant rule and say when to read it. A small project may only need a few lines in `AGENTS.md`. Keep reusable workflows in skills. Document only the parts that vary by project. Keep common setup commands in the project README, repeatable checks in scripts or CI, and release history in the changelog or deployment records.

## Example for a full-stack TypeScript app

These examples assume React, shadcn/ui, Drizzle, Vitest and Playwright. Check the project’s actual commands, directories and triggers before adopting any of them.

> - Keep route handlers thin. Check permissions in `src/server` even when the interface hides an action. Define migrations in Drizzle.
> - Reuse feature components first. Add missing primitives to `src/components/ui` through the shadcn/ui registry.
> - Keep unit tests beside the implementation. Run one with `pnpm exec vitest run <path>`.
> - `pnpm validate` skips integration and browser tests. For persistence changes, run `pnpm test:integration` against an isolated database. For UI flows, run `pnpm test:e2e <path>`.

A release guide might explain that a version tag publishes two packages. If the second publish fails, check the first package’s checksum before retrying the failed job with the same artifacts.

## Check the result

Try one real change. Can you find the right test, run it and identify what remains unchecked? Can you tell which action affects production? Delete any rule that adds no useful information.

Keep one copy of shared instructions. Preserve existing links from `CLAUDE.md` or `GEMINI.md` and any agent-specific rules.
