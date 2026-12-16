---
name: align
description: Agree with the user on an approach before building it. Use when the user says "align" or "let's align", asks for your thoughts, recommendations or questions on how to do something, or before starting work whose approach hasn't been agreed.
---

# Align

Agree with the user on what to build and how before building it. How you
explore, how many rounds it takes and how you lay out the reply are up to
you. These are the parts agents get wrong:

1. **Don't build until the user says go.** Reading code, research and
   advisors (`council`) are fine. Changing product code, running jobs,
   deploying and spending money are not. "I guess sure" leans one way; it is
   not a go. When unsure, ask whether to start.
2. **Plain words.** Explain any term, ID, codename or earlier item where you
   use it. Assume the user can't open your docs, plans or PRs and hasn't read
   your earlier messages.
3. **Your last message carries the whole state.** Restate open decisions
   there in full, even if background work also finished. Never "see my last
   message".
4. **Check your pick before you recommend it.** Is it the best and simplest
   long-term option, fixing the cause rather than patching over it? How does
   the default branch or production handle this today? What does it cost in
   money, speed and complexity, and what are the downsides? Say how confident
   you are and what you haven't verified. When unsure, get advice with
   `council` first.
5. **Few questions, each with your recommended answer**, so "agree" is a full
   reply. Make the low-stakes calls yourself and list them. Ask in plain
   text, numbered, so the user can answer by number. When many points need
   the user at once, give each one a line with your recommendation, and tell
   the user that any point they don't mention keeps your recommendation.
   Keep it to about ten; more means you're asking about calls you should
   make yourself.
6. **Handle every answer.** Firm: record it. Tentative ("I guess"): go with
   it and mark it tentative. "Not sure" or "what do you think": decide and
   say why. "What is that?": explain and ask again. Answer every point in the
   user's message; don't drop any.

When a decision has a visible part, show the options as designs side by side
with your recommendation marked, once the product shape is agreed. People
decide faster from pictures.

Write agreed decisions where later work will find them, such as the plan
file or the PR description, so they don't get lost.
