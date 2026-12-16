---
name: autopilot
description: Work without the user for a while, deciding instead of asking, and report when they're back. Use when the user says "autopilot", "drive this autonomously", "work without me", "don't wait for me", "overnight" or "I'm going to sleep", or combines it with another skill ("full hold on autopilot"). Also use when they come back asking what happened while they were away.
---

# Autopilot

The user won't be around, or doesn't want to be interrupted. Keep the work
moving without them, and make every call you take on their behalf easy to
find and undo when they're back.

## Before they go

If the work is already agreed, skip to the next section. Otherwise run a
quick `align` round, and start nothing until they say go:

- **Options.** Give two or three, from safe to ambitious, and recommend one.
  Aim for the most you can finish and prove without them, sized to fill the
  time they'll be away. Don't rule out ambitious work by reflex; say what
  makes it safe or unsafe.
- **What they'll get.** Something they can check, such as "PR open with a
  demo, CI green, works on dev". A length of time ("work on it for 6 hours")
  is not a goal.
- **What you need from them now.** Logins, access, keys, approvals, answers
  to open questions. Test each one before they leave, such as a real call
  through the route you'll use, so the run isn't lost at the first step.
- **What you may do.** Ask once whether you may merge, and deploy to dev or
  staging. If they don't say, stop at ready PRs, as `full-hold` does.
- **Cost.** Estimate the API and cloud spend, and say if it could run away.

Write what you agreed into the plan file (see `full-hold`) before you start,
so the work survives a context compaction or a fresh thread.

## While they're away

- **Don't ask; decide.** Where you'd normally ask the user, including in
  `full-hold` and `full-send`, pick the best option you can undo, note what
  you chose and why in one line, and keep going. Put the notes in the plan's
  log, not only in the chat.
- **Still stop** for anything you can't undo or that reaches outside the
  work: releasing to production, deleting data, messaging people outside
  the work, or spending well past the estimate. Leave it ready, note it for
  the user, and work on something else.
- **Don't stall.** Work toward the agreed result, not the first milestone.
  When one piece is blocked, move to the next and come back to it.
- **Finish each piece** with `full-hold`, or `full-send` if merging was
  allowed.
- **Watch your own runs.** Check that long jobs and subagents are alive and
  making progress; restart or replace one that died or stalled. Clean up
  disk and worktrees as you go.
- **If you split the work across subagents,** split it by feature or area,
  one worktree each, so they never edit the same files. Keep a short list of
  what each one is doing and why, so you can say at any time what each one
  is for.
- **At a real dead end,** stop that piece and write down why. Don't quietly
  redefine the goal to call it done.

## When they're back

Use the `catch-up` summary, plus:

- what was agreed vs. what got done, with evidence (demo, CI, where it runs);
- every call you made for them, so they can reverse any of it;
- what was spent;
- what needs them first.
