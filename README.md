# astack

Agent skills for the things I do every day with coding agents. They work in
Claude Code and Codex, and use [T3 Code](https://github.com/pingdotgg/t3code)
features when they're available.

Each skill is short on purpose. It covers the few things agents get wrong
and leaves the rest to the model's judgment.

## Skills

| Skill | Say | What it does | When to use it |
|---|---|---|---|
| `catch-up` | "catch up", "take over" | Tells you what the thread is, where it's at, what's left, what's waiting on you and the next step. Reads the plan, then checks the live PR and CI, not the agent's memory. | You come back to a busy thread, or an old one you've forgotten. Or you want an agent to pick up another thread or PR. |
| `align` | "let's align" | Agrees on the approach with you before anything is built: a recommendation, a few plain questions, nothing starts without your go. | Before any work whose approach isn't settled. |
| `council` | "council", "second opinion", "reviewers" | Asks fresh models that didn't do the work for advice on a plan, or a review of a finished change. Fable 5.2, Gemini 4 Neon and GPT 6.3 Astra by default, minus whichever one did the work. "council with X" adds one. | You're unsure about an approach, or want a change reviewed before it merges. |
| `full-hold` | "full hold" | Builds it, proves it in the real app, demos, reviews, opens the PR and gets CI green. Never merges. Longer work runs from a plan file in the PR, so it survives context compactions. | You want a PR that's ready for you to merge. |
| `full-send` | "full send" | Everything in `full-hold`, then merges and checks the deploy. Never releases to production. | Small, safe changes you trust to land without you. |
| `autopilot` | "autopilot", "work without me", "overnight" | Keeps working while you're away: decides instead of asking, logs every call it made in the plan, and reports when you're back. Stops only for things it can't undo. | You're going to sleep or away, or just don't want to be interrupted. Combine it: "full hold on autopilot". |
| `file-pr` | "file a PR" | Writes a short PR: the problem first, then how it was checked, with the demo when there is one. | Opening or updating a PR yourself. `full-hold` uses it. |
| `babysit` | "babysit" | Watches a PR through CI and review bots and fixes the real problems. | A PR is open and you want it taken to green. |
| `demo` | "demo" | Records a short, smooth video and screenshots of the change working in the real app. | You want proof a change works, for you or for the PR. |

How they connect:

- `full-hold` uses `demo`, `council`, `file-pr` and `babysit`.
- `full-send` uses `full-hold`.
- `autopilot` uses `align` if needed, then `full-hold` or `full-send` without stopping to ask, then `catch-up`.
- `align` can call `council` for advice.

GitHub and GitLab are both supported.

## Install

The easiest way: ask your agent.

> Install the skills from https://github.com/artjom-mashanin/astack

Or run it yourself:

```bash
git clone https://github.com/artjom-mashanin/astack ~/.astack
~/.astack/install.sh
```

This covers Claude Code, Codex and Antigravity CLI. `install.sh` links each
skill into `~/.agents/skills`, which Codex and Antigravity read, and from
there into `~/.claude/skills`. For Antigravity it also adds
`~/.gemini/config/skills.json` pointing at that folder, which Antigravity
needs when it runs inside T3 Code.
It also links into every `~/.claude_*` folder if you have more than one
Claude Code config, or only into the folders you pass:
`~/.astack/install.sh ~/.claude ~/.claude_work`.

**Update:** ask your agent to "update astack", or run `git -C ~/.astack pull`.
The skills are links into that folder, so they're current right away. Run
`install.sh` again only after a skill is added or removed.

**Other agents** (Cursor and more): use the open `skills`
installer, then `npx skills update` later:

```bash
npx skills add artjom-mashanin/astack -g -y
```

## Make them yours

Put personal settings in your `CLAUDE.md` or `AGENTS.md` rather than editing
the skills, so you can pull updates without conflicts. One example is which
models sit on your council.

## Requirements

- An authenticated `gh` for GitHub, or `glab` for GitLab.
- `python3` for `babysit`'s `pr-wait` script.
- `council` needs subagents on other providers' models. T3 Code does this
  with `delegate_task`.

## Credits

`catch-up`, `full-hold` (tstack's `full-stop`), `full-send`, `file-pr` and
`babysit` started as adaptations of Theo Browne's [tstack](https://github.com/t3dotgg/tstack)
(MIT), and `babysit/scripts/pr-wait` is copied from it unchanged. Some ideas
come from poteto's [pstack](https://github.com/cursor/plugins/tree/main/pstack)
(MIT). See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## License

[MIT](LICENSE)
