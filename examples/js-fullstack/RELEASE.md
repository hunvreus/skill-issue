# Releasing Proofroom

| Target | Trigger | Check the deployed commit |
| --- | --- | --- |
| `proofroom-staging` | CI passes on `main` | `https://staging.proofroom.example/api/version` |
| `proofroom` | Manual `.github/workflows/promote.yml` | `https://app.proofroom.example/api/version` |

## Promote a staging build

1. Read `sha` from staging’s version endpoint. Match it to the successful CI run and its `proofroom-<sha>` artifact. Record the current production SHA for recovery.
2. In the staging demo project, open a proof as the client, upload a revision as the agency and try to approve from the old tab. Expect a stale warning. Reload and confirm the new revision is pending. Approve it and confirm exactly one approval appears for that revision. Read staging’s SHA again. If it changed, restart at step 1.
3. Check pending D1 migrations against the running production Worker. The workflow applies migrations before switching traffic. If the current Worker cannot run on the new schema, split the change across releases.
4. Confirm inclusions and exclusions. Get explicit approval for `proofroom`, the full SHA and the migration list. Pass that SHA to `promote.yml` as `sha`. It deploys the tested artifact.
5. Check production’s SHA and open the read-only demo proof. Confirm the [current revision and approval history](ARCHITECTURE.md) agree.

## Recovery

If migration fails, stop promotion and inspect which migrations applied. If the migration list changed, get fresh approval for the target, SHA and remaining migrations before retrying. If the Worker fails after deployment, confirm the previous SHA supports the live schema. With rollback approval, run `rollback.yml` with that SHA and repeat the production checks. This restores the Worker only. If the schema is incompatible, prepare a forward fix.
