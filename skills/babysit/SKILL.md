---
name: babysit
description: Watch a PR or MR through CI and review bots and fix the real problems. Use when the user says "babysit" or asks to monitor or watch a PR.
---

# Babysit

## Waiting

Never write your own polling or `sleep` loop. Use one watcher per PR:

- **In T3 Code:** handle the current checks and comments first, then call
  `watch_pull_request` and end your turn. Call `unwatch_pull_request` before
  handing off, blocking or asking the user a question.
- **GitHub, elsewhere:** run
  `scripts/pr-wait <pr> [--repo owner/name] [--until ready|green|any-change]`
  from this skill's folder. Exit 0 means ready or merged, 1 means it needs
  action, 2 means bad input.
- **GitLab, elsewhere:** run `glab ci status --live` in the background and
  wait on it.

When a wake needs no action, end your turn quietly.

## On each wake

- Check the actual list of jobs on the current head; notifications can be
  early or wrong. A manual job that never started, or a failure that is
  allowed to fail, is not a pass. Start only the manual jobs the gate needs.
- Act only on checks and comments newer than the latest push. A push restarts
  the pipeline.
- Check every bot finding against the code. Tell real breaks from flakes; run
  a flaky job again once and say so.
- Advisory bots: fix the real bugs they catch, but never wait on them or
  hold the merge for them.
- Decline false positives and low-value asks with a short written reason,
  marked as written by an agent on the user's behalf, then resolve the
  thread.
- Keep the PR small. Prove each fix, and prefer deleting or narrowing code.
  If fixes start making the PR meaningfully bigger, stop and ask the user.
- GitHub rate limits: check `gh api rate_limit --jq .resources.graphql`, and
  use REST endpoints when GraphQL is low.

## Base branch and merge

- Fetch and check the base before calling the PR ready. Update the branch if
  it's behind, conflicts, or new base commits touch this PR's files.
- If another PR makes this one obsolete, unwatch, report it, and ask before
  closing.
- Merge only when explicitly asked, such as under `full-send`. Otherwise
  unwatch and report that the PR is ready.
