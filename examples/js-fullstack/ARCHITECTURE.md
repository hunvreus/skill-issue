# Proofroom approvals

## Two tabs, one decision

A client opens revision 7. An agency uploads revision 8. The client clicks **Approve** in the original tab. Revision 8 must stay pending, even if the client has permission to approve it.

## How a decision reaches D1

1. `ApprovalPanel.tsx` sends the displayed revision ID to `POST /api/proofs/:proofId/approvals`. The route takes the reviewer ID from the session.
2. `src/server/proofs/approve.ts` uses one conditional insert. The reviewer must still belong to the proof’s project with approval rights, and the submitted revision must still be current. Separate checks would let an upload or permission change slip in before the write.
3. A stale submission returns `409` to an authorized reviewer. The panel offers to load the new revision. It never retries approval against a different revision.

## Why approvals survive uploads

Each upload creates an immutable revision and advances `proofs.currentRevisionId` in one batch. Approval rows retain their original revision IDs for the audit trail. A unique key on `(revisionId, reviewerId)` prevents duplicate decisions on retry.

`src/server/proofs/status.ts` marks the proof approved when its current revision has an approval. Copying a status flag onto the proof would give uploads and approvals two values to keep in sync.

The two-tab case in `e2e/approval.spec.ts` exercises this boundary. Use it when [verifying a release](RELEASE.md).
