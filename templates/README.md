# Writing AGENTS.md

Start with the [full-stack TypeScript example](fullstack-js/AGENTS.md). Copy the relevant sections into the project's root `AGENTS.md`. Maintain that copy in the project so each checkout carries the instructions that match its code.

## What to include

Keep rules that change how an agent would work here. A useful rule answers a concrete question.

- **Architecture.** Which boundaries must survive a refactor? Which contracts or stored data must remain compatible?
- **Code and UI.** Which local patterns should the agent reuse? Where does the project deliberately differ from framework defaults?
- **Testing.** Where does each kind of test belong? How do you run one? Which checks need fixtures, isolated services or a separate command?
- **Documentation.** Who reads it? Where is the source? Which editorial decisions need judgment?
- **Releases.** Which actions publish, deploy or change live state? State approval requirements directly and link the procedure.

For example, if routine checks skip browser tests, make that easy to discover.

> Put browser regressions in `tests/e2e/*.spec.ts`. Run `pnpm test:e2e <path>` separately because `pnpm validate` skips browser tests.

Skip irrelevant sections. Keep version-specific exceptions, current release status and temporary tasks out of standing instructions.

## Where details belong

| Location              | What belongs there                                                   |
| --------------------- | -------------------------------------------------------------------- |
| Scripts, tests and CI | Repeatable procedures and rules a machine can check                  |
| `README.md`           | Product overview, setup and common commands                          |
| `ARCHITECTURE.md`     | Code map, important constraints and why decisions were made          |
| `CONTRIBUTING.md`     | How external contributors can help, including whether you accept PRs |
| `docs/`               | User documentation                                                   |
| `RELEASE.md`          | Release order, verification and recovery around the automated steps  |

Use existing equivalents. Add a separate guide only when a task needs detail that would distract from everyday work. Link it from `AGENTS.md` and say when to read it.

## Before adopting a template

Check the actual scripts, CI, test fixtures and deployment triggers. Replace the example paths, package manager, commands and approval rules. Remove references to files and tools the project doesn't use. Preserve existing project-specific safeguards.

If several agents need the same rules, keep one copy. For example, where symlinks are supported, point `CLAUDE.md` and `GEMINI.md` at `AGENTS.md`.

Try the instructions on a real change. Can you locate the right test, run it and tell what remains unchecked? When mistakes repeat, prefer a test, a clearer command or a simpler implementation.
