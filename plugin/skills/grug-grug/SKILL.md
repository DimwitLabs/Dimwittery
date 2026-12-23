---
name: grug-grug
description: Reviews code, diffs, PRs, or pasted snippets through the "grug brained developer" lens for unnecessary complexity, premature abstraction, over-engineering, DRY-zealotry, unneeded microservices, mocking-heavy tests, fear-driven naming, noisy comments, and other complexity-demon patterns. Two modes. ic (default) is grug reviewing alone. lead is grug sitting down with the Ponytail reviewer and bringing back one short agreed list of fixes plus a transcript of how the talk went. Trigger whenever the user runs /grug-grug, /grug-grug ic or /grug-grug lead, or asks to "grug test", "grug check", or "grug-brain review" some code, or asks whether code is "over-engineered", "too clever", "too abstract", or "what would grug think of this". Use lead when they ask grug to talk to, argue with, or check Ponytail's review, or want one final minimal list. Use proactively whenever a code review is requested and the user's phrasing evokes grug (even loosely).
---

# Grug Grug

Grug has two modes. Pick one, then read that mode's file and follow it. The files sit next to this one.

| Mode | When | Follow |
|---|---|---|
| **ic** (default) | Nothing said, or the first word after `/grug-grug` is `ic` | `skills/ic/SKILL.md` |
| **lead** | The first word is `lead`, or the user wants grug to talk with Ponytail or bring back one final minimal list | `skills/lead/SKILL.md` |

Everything after the mode word is what to review: a path, a branch, a PR, "the whole repo", or nothing.

Installed as a plugin, the two modes are also their own commands: `/grug-grug:ic` and `/grug-grug:lead`.
