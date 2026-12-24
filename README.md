<img src="plugin/.claude-plugin/icon.png" width="96" alt="">

# Dimwittery

[![AI-DECLARATION: copilot](https://img.shields.io/badge/䷼%20AI--DECLARATION-copilot-fee2e2?labelColor=fee2e2)](https://ai-declaration.md)
[![Dimwit Pledge](https://dimwit.me/pledge.svg)](https://dimwit.me/pledge)

Small skills for coding agents, all under one roof. See them at [dimwit.me/dimwittery](https://dimwit.me/dimwittery).

> [!NOTE]
> This project is backed by the [Dimwit Pledge](https://dimwit.me/pledge).

## Using it

Add Dimwittery to Claude Code and install it:

```
/plugin marketplace add DimwitLabs/Dimwittery
```

```
/plugin install dimwittery@dimwittery
```

One install brings every skill:

| Skill | What it does | Run it |
|---|---|---|
| [grug-grug](https://github.com/DimwitLabs/grug-grug) | Reviews code for needless complexity | `/dimwittery:grug-grug`, or a mode directly: `/dimwittery:grug-grug-ic`, `/dimwittery:grug-grug-lead` |
| [no-comments](https://github.com/DimwitLabs/no-comments) | Strips comments that only repeat the code | `/dimwittery:no-comments` |
| [ai-declare](https://github.com/DimwitLabs/ai-declare) | Declares how much AI went into a repo | `/dimwittery:ai-declare` |

## What leaves your machine

- **grug-grug and no-comments:** Nothing. They only read and edit files in your project.
- **ai-declare:** It talks to the [AI-DECLARATION.md API](https://ai-declaration.md/api/), which Dimwit runs. It fetches the spec's versions, levels and processes, then sends the `AI-DECLARATION.md` file it just wrote to be validated. The API checks the text and returns the result without storing it.

No skill reads or collects personal data.

## How it is put together

Each skill is written, and versioned, in its own repository. The plugin lives in [`plugin/`](plugin), and `sync.sh` copies each skill's files into `plugin/skills`. An action runs it every day and raises the plugin's version when a skill has changed.

To add a skill:

1. Add its repository and the files to copy to `sync.sh`, then run it.
2. Add a row to the table above and a card to [dimwit.me/dimwittery](https://dimwit.me/dimwittery).

To release an update, change the skill in its own repository and raise its version there. Bump the skill's version tag on [dimwit.me/dimwittery](https://dimwit.me/dimwittery) too. The next sync brings it here.

## Thanks

- **Yujia Qiao:** Wrote the first skill for Dimwit's [AI-DECLARATION.md](https://ai-declaration.md) spec. `ai-declare` began as a copy of [theirs](https://github.com/yujqiao/ai-declare) and now works directly with the API.
