---
name: council
description: Get advice or a review from a panel of other models. Use when the user says "council", "advisors", "second opinion", "review panel", "reviewers", "have it reviewed" or "review it", "council with <model>" or "council without <model>", or when you are unsure about an approach and want independent views before recommending one.
---

# Council

Independent views from fresh models that didn't do the work and haven't seen
your conclusion. Pick the mode from the request:

- **Advice:** on a question, problem or plan, before building or when a call
  is unclear. You get options back and give your own recommendation.
- **Review:** on a plan or a finished change, at the end of a PR or
  milestone. You get findings back, check them, then fix or decline each.

## Seats

Defaults, at high reasoning, whichever model did the work (Opus building
still gets these seats):

- **Advice:** Claude Fable 5.2, Gemini 4 Neon and Astra 6.3.
- **Review:** Claude Fable 5.2 and Gemini 4 Neon. Add Astra 6.3 when the
  change is large or risky: security, data, money, or architecture.

The user's
instructions override this, whether in this message, earlier in the thread
or in their `CLAUDE.md` / `AGENTS.md`. "Council with X" adds a seat and
"without X" removes one.

Every named seat must actually run. If a model isn't available, say so and
ask; never swap in another one silently. Run the seats in parallel as
read-only subagents on their own providers (`delegate_task` in T3 Code).
Seats must not start subagents.

## When

Sparingly. Advice: once before implementation, or when a call is genuinely
unclear. Iterate with the seats only when the user asks for it or the first
round splits. Review: once on the final diff of a PR or milestone, or on a
plan when asked. Never per commit.

## The brief

Give every seat the same brief: the goal, the repo path, the base and head
SHAs (or the plan's path), what's out of scope, and the check results. Leave
out your own conclusion and proposed fix so each seat works it out
independently.

For a review, add:

```
Review only. Do not edit, commit, push, comment, or start subagents.
Read the surrounding code. Find real bugs, broken callers, and mismatches with the goal.
Skip style unless it hides a bug. Favor the smallest change.
Flag code, guards, or tests that aren't needed.
Don't ask for tests on rare edge cases or polish. Reproduce a finding by running it when that's cheap.
Severity: blocker (the goal is broken), should (a real bug people will hit), nit (everything else).
Reply:
VERDICT: GO or NO-GO
[severity] file:line issue. Fix: suggestion
```

For advice, ask each seat for its options, its recommendation, the downsides
and its confidence.

## Handling what comes back

- Check every finding against the code yourself before acting on it. Some are
  wrong and some are over-rated. Rare edge cases are nits however they're
  labeled. Merge findings that share a cause.
- Fix real blockers and shoulds with the smallest change. Decline the rest in
  one line each. Don't grow the PR to satisfy reviewers. If fixes start
  making it meaningfully bigger, stop and ask the user.
- Re-check only after fixing a blocker: send it to the seat that raised it,
  scoped to that finding and the fix diff. Otherwise read the fix yourself
  and say it wasn't re-reviewed. Stop after two rounds and ask the user;
  running out of rounds is not approval.
- In advice mode the seats' views are input. Make your own call.

## Report

Keep it short:

- who reviewed which version (SHA or plan revision);
- each seat's verdict or recommendation;
- where the seats agreed and where they split;
- what you fixed, declined (with the reason) or deferred;
- your own call, with your confidence.

A small table works well:

```markdown
| Seat | Verdict | Notes |
| --- | --- | --- |
| Fable 5.2 | GO | one should, fixed |
| Gemini 4 Neon | NO-GO → GO | blocker in X, fixed and re-checked |
```

When a PR is open, put the report in the PR description, not in a comment.
