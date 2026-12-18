# Release inventory

## Find outstanding work

For each repository, compare the verified live revision with the candidate. Inspect the release branch, changelog and merged PRs. The newest tag may belong to a different target.

- Query each remote with `git ls-remote --heads "$remote"`. Check all open PRs, including drafts and forks, through the host. Treat stale, partial or inaccessible results as unknown.
- Check local branches and stashes. Compare `git worktree list --porcelain` with the registration directory reported by `git rev-parse --git-path worktrees` and actual checkout paths. Flag missing or orphaned entries. Never prune or repair during inventory.
- Inspect every checkout, including detached ones, for staged, unstaged and untracked files, in-progress Git operations and submodule changes.
- Group branch and PR duplicates. Check the live diff for squashed or cherry-picked changes before marking work shipped.

## Confirm and recheck

Group included, deferred and already released changes by target. Flag undecided items. For each inventory gap, show whether it could change the release decision. A verified candidate diff can rule out unrelated work on an inaccessible fork. An unverified live revision blocks comparison. Excluding work never authorizes deletion.

Record the confirmed scope. Before each publishing action, refresh the inventory and reconcile expected merges and version edits. Compare the entire live-to-candidate diff with the confirmed scope. Stop on missing or extra changes. Reconfirm changed scope and obtain approval for each new revision.
