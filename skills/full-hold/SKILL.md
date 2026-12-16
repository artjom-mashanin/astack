---
name: full-hold
description: Take the task end to end to a PR or MR that is ready for the user to merge, and never merge it. Use when the user says "full hold", or "full stop" (even as a closing "Full stop." that reads like emphasis).
---

# Full Hold

Finish the task and hand over a PR or MR that is ready to merge. Never merge
and never release. "Finish", "proceed", "fully implement" and "drive to
completion" all mean this: ready for review, not merged.

## Permissions and limits

- You may commit, push, update the branch from its base, and force-push this
  task's branch with `--force-with-lease`.
- You may run the checks the change needs without asking: tests, the app, a
  browser, a simulator or device.
- Never merge, turn on auto-merge, join a merge queue, push to the default
  branch, deploy to production or release.

## Steps

1. **Start in the right place.** Branch from the latest default branch if
   you're on it. If a PR or MR already exists for this work, use it. One PR
   per piece of work; plans and docs go in the same PR. Don't open a second
   one without asking.
2. **Work from a plan for anything bigger than one sitting.** Keep a plan
   file in the PR. Use the repo's plan format if it has one; otherwise a
   short markdown file with the goal, what "done" looks like, the steps,
   decisions made, and a progress log. Update it as you go: after each
   step, after each decision, and before anything long-running. After a
   context compaction, or when picking the work back up, re-read it before
   doing anything else.
3. **Make the smallest change that does the job.**
4. **Prove it works in the real app, not only in tests.**
   - Run the focused tests for what changed. Don't run the whole suite
     locally unless the change is broad; CI runs the full gate.
   - Mind machine load: when other agents are running, keep heavy commands
     few and one at a time.
   - Validate it yourself instead of handing the user a list of things to try.
5. **Demo it.** For any visible or behavior change, use `demo`.
6. **Review.** For anything beyond a small change, run one `council` review
   on the final diff and handle the findings as that skill says.
7. **File.** Open or update the PR or MR with `file-pr`, as ready, not draft.
8. **Babysit.** Use `babysit` to get CI and review bots to green.
9. **Check the gate yourself on the live forge.** All of these must hold:
   - The PR is open, up to date with its base, has no conflicts, isn't a
     draft, and auto-merge is off.
   - Every required job ran and passed on the head commit. List the jobs: a
     pipeline marked "passed" or a watcher saying "all checks passed" is not
     proof. A manual job that never started, or a failure that is allowed to
     fail, does not count as passed.
   - Review threads are resolved.
10. **Clean up.**
   - Stop the servers and processes you started, by PID.
   - Delete the build output you made.
   - Remove the worktree once it's clean and pushed, if nothing else uses it.

## Handoff

In plain words:

- the PR link and what it changes for users;
- how it was proven: what ran, what didn't, and what isn't validated;
- the council result, including who reviewed which version;
- risks, and the calls you made on your own.

End with: "Open, not merged, not released."

## When blocked

Stop watching the PR and ask the user, with your recommendation first, in any
of these cases:

- you can't prove the change works;
- the goal is ambiguous;
- the work looks obsolete;
- the next step is out of scope, such as production or deleting data.

The question tool is fine here. Decide everything else yourself and list
those calls in the handoff. On `autopilot`, don't ask: decide as that skill
says.
