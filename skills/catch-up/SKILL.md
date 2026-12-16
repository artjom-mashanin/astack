---
name: catch-up
description: Catch the user up on this thread, or take over another thread, PR or branch. Use when the user says "catch up" or "catch me up", both when a lot happened since their last message and when the thread is old and they no longer remember it, and when they say "take over".
---

# Catch Up

Get the user back into this thread with as little reading as possible. Two
cases look the same from here: a lot of work happened since their last
message, or the thread is a day or more old and they have forgotten it.
Assume they remember their last message and nothing after it.

## 1. Check the live state

If the work has a plan file, read it first. Then fetch `origin` and check
against the live forge (GitHub or GitLab) and the default branch, not
against what this thread or the plan remembers:

- Is the PR or MR open, merged or closed? What is the state of each CI job on
  its current head? List the jobs; a summary line is not proof.
- Does the problem still exist on the default branch, or was it fixed,
  removed or replaced by newer work?
- Did someone else get further, with a merged fix or an open PR that is
  further along?
- Is it still worth the user's attention?

## 2A. Still needed: bring it up to date

- Look at what changed on the base since the branch diverged: changed APIs,
  moved or deleted code, new invariants. A clean rebase does not prove the
  work still fits.
- If it still fits, update the branch onto the fresh base the way the repo
  does it (rebase or merge). Use a disposable worktree if the active one has
  uncommitted user edits. Check `git range-diff`, run focused checks for the
  touched area, and push with `--force-with-lease` against the pre-update
  head.
- If the goal still holds but the implementation no longer fits, don't push.
  Describe the smallest rewrite that would.

## 2B. Looks obsolete: recommend dropping it

Don't close anything yet. Give the evidence and say what dropping would mean:
which PRs and issues close and what gets cleaned up. Wait for the user's yes.

On yes:

1. Close this thread's own PRs and issues with a one-line reason. Never close
   or merge a teammate's PR. If you close in favor of a teammate's open PR,
   say so on their PR and leave the shared issue open for it.
2. Stop processes this task started, by recorded handle (task ID, or a PID
   after checking its command line), never by name, port or pattern. Remove
   its worktree only when clean and pushed. Leave anything shared or
   user-owned and mention it.
3. In T3 Code, unwatch its PRs and settle the thread as the last step.

## Taking over someone else's work

When the user asks you to take over a PR, branch or another agent's thread,
do the same checks on that work first. Read its review findings and the
user's later corrections too. Treat the handoff as context, not proof, and
don't defend the old implementation because it exists.

Then finish the original goal, with `full-hold` unless the user says
otherwise. Continue on your own branch unless told to work in place, and
don't change someone else's PR without permission. Keep the original
authors' credit: keep their commits and co-author lines, and name them and
link their PR in yours.

## 3. The summary

Plain English the user can scan in about 15 seconds. No commit logs or diff
play-by-play. Leave out hashes, file paths and internal labels unless the
user needs one to act. Call things by names the user would recognize.

- **What this is:** one sentence on the problem and why it matters.
- **Where it's at:** PR link, what's built, what was checked and by whom,
  what wasn't, and the live CI and review state.
- **What's left:** one to three bullets.
- **Waiting on you:** every decision only the user can make, restated in full
  with the context needed to decide from this reply alone and your
  recommendation first. Never point at an earlier message instead. Say
  "nothing" when nothing waits.
- **Next step:** one concrete action, recommendation first.
