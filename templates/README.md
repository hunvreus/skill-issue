# Project instructions

Start with [AGENTS.md](AGENTS.md). Copy it into the project, replace the `{{placeholders}}` with verified facts and remove unused sections and links. Or run the [setup skill](../skills/setup/SKILL.md) in the target repository.

| File | Keep it when |
| --- | --- |
| [AGENTS.md](AGENTS.md) | A local rule changes how someone should approach a task. |
| [ARCHITECTURE.md](ARCHITECTURE.md) | A boundary, compatibility constraint or decision needs an explanation. |
| [RELEASE.md](RELEASE.md) | Publishing order, verification or recovery requires knowledge missing from the automation. |

Use existing equivalents. Link each guide from the relevant rule and say when to read it. A small project may only need a few lines in `AGENTS.md`. Keep reusable workflows in skills. Document only the parts that vary by project. Keep common setup commands in the project README, repeatable checks in scripts or CI, and release history in the changelog or deployment records.

## Worked example

Proofroom is a fictional design review app built with TypeScript, React, shadcn/ui, Drizzle and Cloudflare Workers. These are sample project documents. The source files, commands and deployment workflows they describe are illustrative.

Suppose a client approves a design from an old browser tab after a new revision arrives.

- [AGENTS.md](../examples/js-fullstack/AGENTS.md) tells you where to make the change and which tests the routine check skips.
- [ARCHITECTURE.md](../examples/js-fullstack/ARCHITECTURE.md) explains why the database checks the revision during the write.
- [RELEASE.md](../examples/js-fullstack/RELEASE.md) turns the same scenario into a staging check and explains what a rollback restores.

Keep repeatable work such as [reviewing a diff](../skills/review/SKILL.md) or [preparing a release](../skills/release/SKILL.md) in skills. Keep the two-tab check and the migration order in the project.

## Check the result

Try one real change. Can you find the right test, run it and identify what remains unchecked? Can you tell which action affects production? Delete any rule that adds no useful information.

Keep one copy of shared instructions. Preserve existing links from `CLAUDE.md` or `GEMINI.md` and any agent-specific rules.
