---
name: full-send
description: Take the task end to end to a merged PR or MR with nobody watching. Use only when the user says "full send".
---

# Full Send

The same as `full-stop` up to the gate, then merge. Only take this autonomy
when the user said "full send" for this task.

## Steps

1. Follow `full-stop` steps 1 to 8 (it explains the steps, even though its
   rule is never to merge).
2. **Merge** once the gate passes, using the repo's normal method, never an
   admin override. With a merge queue or auto-merge, wait until the forge
   shows the PR as merged.
3. **Stacked PRs:** merge from the bottom up. After a squash merge, update
   the next PR onto the default branch and let its pipeline run again before
   merging it.
4. **After merging,** watch the default branch's pipeline and any deploy it
   triggers automatically, such as to a dev or staging environment. If
   something breaks, fix it forward quickly or revert, and tell the user.
5. **Clean up** the branch and worktree.
6. **Report:** PR link, merge commit, proof, the calls you made, and the
   deploy status.

## Never

- Release or deploy to production without the user's explicit yes for that
  release. Merging is not releasing.
- Merge on a summary. List the jobs on the head commit and check each one.

## When blocked

Same as `full-stop`: stop watching and ask, recommendation first. On
`autopilot`, decide instead, as that skill says.
