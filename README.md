# astack

Agent skills for the things I do every day with coding agents. They work in
Claude Code and Codex, and use [T3 Code](https://github.com/pingdotgg/t3code)
features when they're available.

Each skill is short on purpose. It covers the few things agents get wrong
and leaves the rest to the model's judgment.

## Skills

| Skill | Say | What it does |
|---|---|---|
| `catch-up` | "catch up", "take over" | Tells you what this thread is, where it's at, what's left and the next step, on a busy thread or an old one you've forgotten. Also takes over another thread or PR. |
| `align` | "let's align" | Agrees on an approach with you before anything gets built. |
| `council` | "council", "advisors", "second opinion", "reviewers" | Gets advice or a review from fresh models that didn't do the work. Fable 5.2 and Gemini 4 Neon by default; "council with X" adds a seat. |
| `full-stop` | "full stop" | Takes the work to a PR that's ready for you to merge. Never merges. |
| `full-send` | "full send" | The same, then merges and checks the deploy it triggers. Never releases to production. |
| `file-pr` | "file a PR" | Writes a short PR: the problem first, then how it was checked, with the demo when there is one. |
| `babysit` | "babysit" | Watches a PR or MR through CI and review bots and fixes the real problems. |
| `demo` | "demo" | Records videos and screenshots of the change working and attaches them. |
| `autopilot` | "autopilot", "work without me", "overnight", "full stop on autopilot" | Keeps working while you're away: decides instead of asking, notes every call it made, and reports when you're back. If the work isn't agreed yet, agrees it with you first. |

How they connect:

- `full-stop` uses `demo`, `council`, `file-pr` and `babysit`.
- `full-send` uses `full-stop`.
- `autopilot` uses `align` if needed, then `full-stop` or `full-send` without stopping to ask, then `catch-up`.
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

This covers Claude Code and Codex. `install.sh` links each skill into
`~/.agents/skills`, which Codex reads, and from there into `~/.claude/skills`.
It also links into every `~/.claude_*` folder if you have more than one
Claude Code config, or only into the folders you pass:
`~/.astack/install.sh ~/.claude ~/.claude_work`.

**Update:** ask your agent to "update astack", or run `git -C ~/.astack pull`.
The skills are links into that folder, so they're current right away. Run
`install.sh` again only after a skill is added or removed.

**Other agents** (Cursor, Antigravity CLI and more): use the open `skills`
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

`catch-up`, `full-stop`, `full-send`, `file-pr` and `babysit` started as
adaptations of Theo Browne's [tstack](https://github.com/t3dotgg/tstack)
(MIT), and `babysit/scripts/pr-wait` is copied from it unchanged. Some ideas
come from poteto's [pstack](https://github.com/cursor/plugins/tree/main/pstack)
(MIT). See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## License

[MIT](LICENSE)
