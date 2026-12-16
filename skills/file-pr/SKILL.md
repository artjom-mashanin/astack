---
name: file-pr
description: File or update a concise pull request or merge request. Use when the user asks to file, open or create a PR or MR, and when full-hold or full-send reach that step.
---

# File PR

## Before filing

Check whether a PR or MR already exists for this work, on this branch or on
another branch for the same work. If one does, update it instead of opening
another. Review the diff against the base to make sure it matches the goal.

## Title

Follow the repo's conventions; recent merged PRs and the git history show
them. Prefer a short, human-readable title that says why the change matters:

BAD

> perf(server): negotiate permessage-deflate on the websocket

GOOD

> perf(server): cut websocket frame size by 70%+ with gzipping

## Description

- **Open with the problem in plain words,** taken from the user's original
  ask, then briefly the fix. Don't lead with a list of what changed.

  BAD

  > Removed implicit workspace carry-over from every "new thread" entry point (cmd+n, sidebar buttons, command palette). Deleted buildContextualThreadOptions and the sidebar's seed-context machinery.

  GOOD

  > My "new worktree" default was ignored when starting new threads on existing worktrees. Now your preferences always apply.

- **Where it stands:** for ongoing or multi-part work, keep a short status
  section near the top and update it whenever the status changes.
- **Verification:** what you ran to prove the change, what you skipped and
  what isn't validated. `Tests kept: none` is fine when the proof is shown.
- **Demo:** for a visible or behavior change, embed the `demo` videos and
  screenshots so they render on the page, then check the rendered page. If
  there is no demo, say why in one line.
- **Attribution:** end with `Created with <model> in <harness>.`, naming any
  subagent models that wrote part of the change. Skip it when the repo's
  rules say no AI attribution. Use the human-readable model name the harness
  reports.

Check the title, description and attachments for secrets and private
details, such as real customer data, email addresses and keys.

## Filing

Open it as ready, not draft, so review bots run, unless the user asked for a
draft.

- GitHub: `gh pr create`. If GraphQL is rate limited, use
  `gh api repos/<owner>/<repo>/pulls -f title=... -f head=... -f base=... -F body=@<file>`.
- GitLab: `glab mr create`.

If the user also asked you to watch it, continue with `babysit`.
