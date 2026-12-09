# Full-stack TypeScript app

Keep changes focused. Report what you verified and any gaps.

## Architecture and code

- Read `ARCHITECTURE.md` before changing subsystem boundaries. Record consequential decisions, surprising constraints and their rationale there.
- Keep route handlers thin. Put authorization, validation and persistence in `src/server`. Define data models and migrations in Drizzle. Keep client API helpers in `src/lib`.
- Prefer small functions, clear names, simple control flow and explicit failures. Comment on non-obvious intent and constraints.
- Inline single-use helpers when the inline code is clearer. Extract shared behavior when callers depend on the same contract or must change together. Similar code alone is a weak reason to share it.
- Validate inputs at system boundaries. Check dependency types before assuming an API shape. Use narrow interfaces and top-level type imports. Limit and explain unavoidable `any`.
- Ask before removing intentional behavior. Check existing consumers and stored data before changing a contract. Remove superseded code once callers have migrated.

## Interface

- Keep feature UI with its feature. Reuse existing components first. Add missing primitives to `src/components/ui` through the shadcn/ui registry. Follow the documented composition patterns.
- Drive configuration controls from the schema. Enforce permissions on the server even when the UI hides an action.

## Testing

- Cover changed behavior at the narrowest useful level. For bugs, reproduce the failure in a regression test. Reuse nearby fixtures.
- Put Vitest cases beside the implementation in `*.test.ts`. Run a file with `pnpm exec vitest run <path>`.
- Put persistence and service integration cases in `tests/integration/`. Run `pnpm test:integration` against an isolated database.
- Put browser flows in `tests/e2e/*.spec.ts`. Run a file with `pnpm test:e2e <path>`.
- Run every changed test. Fix failures or explain why an expectation is stale when updating it.
- Run `pnpm validate` for routine checks. Run affected integration and browser suites separately. For cross-cutting changes, also run `pnpm build`.

## Documentation

- Update affected user docs and examples with the change. Edit source files and regenerate derived output.
- Give each page one purpose. Teach through a worked example, solve a task, describe a contract for lookup, or explain why something works. Link related pages.
- Address the reader directly. Use sentence-case headings, plain language, exact names and working examples. Show how to verify the result of a procedure.

## Releases

- Follow `RELEASE.md` when preparing, publishing or recovering a release.
- Obtain explicit approval for the exact target before publishing packages, pushing release tags or deploying to production.
