# Proofroom

Agencies upload design revisions. Clients approve the exact revision they reviewed.

## Working here

- Read [the approval flow](ARCHITECTURE.md) before changing uploads, permissions or approvals. Keep the revision ID from the open tab through to the database write.
- React screens share `src/features/proofs/ApprovalPanel.tsx`. Reuse its pending, stale and approved states. Shared shadcn/ui primitives live in `src/components/ui`.
- Route handlers parse input and resolve the session. Enforce project access in `src/server/proofs`, including for requests from the client portal.
- Edit the Drizzle schema in `src/db/schema.ts`. Run `pnpm db:generate` and review the SQL in `drizzle/`. Leave applied migrations untouched.

## Verification

- Run `pnpm validate` before handoff. It covers lint, TypeScript and Vitest unit tests. Focus the approval rules with `pnpm exec vitest run src/server/proofs/status.test.ts`.
- For permission or persistence changes, also run `pnpm test:integration`. It applies migrations to a disposable local D1 database.
- For the review screen, run `pnpm exec playwright test e2e/approval.spec.ts`. Keep the two-tab regression case.
- Report skipped checks and what remains unverified.

## Releases

Merging to `main` deploys staging. Follow [the release guide](RELEASE.md) before promotion. Confirm scope first. Get explicit approval for the production target, commit and pending migrations before dispatching the workflow.
