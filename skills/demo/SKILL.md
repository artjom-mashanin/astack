---
name: demo
description: Record short videos and screenshots of a change working in the real app, as evidence for the user or a PR. Use when the user says "demo" or asks for evidence, a recording, a walkthrough or screenshots, and for any visible or behavior change under full-stop or full-send.
---

# Demo

Show the change working the way a person would use it, so the user can see it
without running anything. How you record is up to you. What matters is that
the result is sharp, easy to follow and at a comfortable pace.

## Plan it first

Before recording, write a short shot list:

- a title card saying what the video shows;
- the steps, each with a one-line caption;
- an end card with the result.

One flow per video, about 20 to 60 seconds. Use seeded or fake data only, in
the real app with the change: web, desktop, simulator or device.

## What a good video looks like

- **Easy to follow.** A visible cursor that moves smoothly to each target,
  with clicks shown. On mobile, show taps instead. Captions sit in a bar at
  the bottom, one per step, saying what is happening and why it matters. No
  voice-over.
- **A comfortable pace.** Not so fast the viewer misses things, not so slow
  it drags. Let each meaningful change stay on screen for about a second.
  Type at human speed. Cut loading waits, or speed them up with a short
  "loading" caption.
- **Sharp.** Record at full resolution (2x on retina) and export a crisp MP4.
  Default browser-automation recordings are often soft and low-resolution, so
  check yours isn't.
- **Complete.** Cover each changed flow, light and dark, and each platform the
  change touches. Take screenshots of the key states, with before and after
  when something changed visually.

## Check before showing

Watch every video yourself from start to finish, and pull a few frames to
look at closely. Re-record when you find:

- text that is blurry or too small to read;
- a pace that is too fast or too slow;
- broken, squashed or overflowing UI;
- captions that don't match what is on screen;
- private data in any frame, such as real names, email addresses or keys.

## Deliver

- Attach the videos and screenshots so they play on the PR page, using the
  forge's upload route. If a video won't play inline, add a GIF preview and
  link the video. Check the rendered page.
- Give the local paths too.
- Say what couldn't be filmed and why.
- Delete scratch recordings and builds once they're attached.
