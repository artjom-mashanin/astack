---
name: overnight
description: Plan and run unattended work while the user sleeps or is away, and report on it after. Use when the user says "overnight", "I'm going to sleep", "work on this while I sleep" or "while I'm away", and when they come back asking what happened overnight.
---

# Overnight

The user is about to leave for hours. Agree on a night's work they'll be glad
to wake up to, make sure nothing will block it, then drive it without them.

## Evening: agree on the night

This is an `align` round: nothing starts until the user says go.

- **Options.** Give two or three, from safe to ambitious, and recommend one.
  Aim for the most you can finish and prove without the user. Size it to fill
  the night yourself; don't wait to be asked "is that enough?". Don't rule out
  ambitious work by reflex. Say what makes it safe or unsafe.
- **What the user will have in the morning.** Something they can check, such
  as "PR open with a demo, CI green, works on dev". A length of time ("work on
  it for 6 hours") is not a goal.
- **What you need from them before they go.** Logins, access, keys,
  approvals, answers to open questions. Test each one now, such as a real call
  through the route you'll use, so the night isn't lost at the first step.
- **What you're allowed to do.** Ask once whether you may merge, and deploy to
  dev or staging. If they don't say, stop at ready PRs, as `full-stop` does.
  Never release to production without their explicit yes.
- **Cost.** Estimate the API and cloud spend, and say if it could run away.

## Night: drive it

- Work toward the agreed morning result, not the first milestone. When one
  thing is blocked, move to the next and come back to it.
- Make reversible calls yourself and note each in one line: what you chose
  and why. Put the notes where the work lives (the plan or the PR), not only
  in the chat.
- Take each piece of work through `full-stop`, or `full-send` if merging was
  allowed.
- Keep an eye on your own runs. Check that long jobs and subagents are still
  alive and making progress; restart or replace one that died or stalled
  instead of waiting on it. Clean up disk and worktrees as you go.
- If you hit a real dead end, stop that piece and write down why. Don't
  quietly redefine the goal to call it done.

## Morning: report

When the user comes back, use the `catch-up` summary, plus:

- what was agreed vs. what got done, with evidence (demo, CI, where it runs);
- the calls you made on their behalf;
- what was spent;
- what needs them first.
