---
name: demo
description: Record short videos and screenshots of a change working in the real app, as evidence for the user or a PR. Use when the user says "demo" or asks for evidence, a recording, a walkthrough or screenshots, and for any visible or behavior change under full-stop or full-send.
---

# Demo

Show the change working the way a person would use it, so the user can see it
without running anything.

## Record

- Run the real app with the change: web, desktop, simulator or device. Use
  seeded or fake data only.
- Record each changed flow end to end, one short video per flow. Use a
  natural pace or speed it up, and cut the dead waits.
- Show the cursor and the clicks, with one short caption per step saying
  what is happening.
- Cover light and dark, and each platform the change touches.
- Take screenshots of the key states, with before and after when something
  changed visually.
- Use whatever drives the app well: Playwright, the harness's browser or
  device tools, or a screen recorder. Use `ffmpeg` to trim, speed up and
  make GIF previews.

## Check before showing

Watch every video yourself from start to finish. Re-record when you find:

- text that is blurry or too small to read;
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
