---
name: lead
description: Grug as lead. Grug sits down with the Ponytail reviewer (ponytail-review for a change, ponytail-audit for a whole codebase), argues each finding, and brings back one final bare-minimum list of fixes to implement, plus a short human transcript of how the talk went. Use when the user runs /grug-grug lead or /grug-grug:lead, asks grug to talk to, argue with or check Ponytail's review, or wants one final low-complexity list from two reviewers. Changes no code.
---

# Grug It (Lead)

Two reviewers, one list. Ponytail hunts bugs, risk and load. Grug hunts complexity. Alone, each one over-asks: Ponytail adds guards, grug clubs things that were load-bearing. Lead mode makes them argue so the user gets only the fixes that survive both.

Grug's own review rules are in `../ic/SKILL.md` (the IC mode, next to this folder). Read it first: its rules for finding the code, keeping the context small, the checklist, comments and voice all apply here.

## Step 1: Pick the scope and the Ponytail skill

- The whole repo, a whole package, "the codebase", "audit" → `ponytail:ponytail-audit`.
- Anything smaller (uncommitted changes, a branch, a PR, recent commits, named files, or nothing named) → `ponytail:ponytail-review`.

Write the scope down in one line. Both reviewers get the same one.

If neither Ponytail skill is installed, say so in one line and run IC mode instead. Never write Ponytail's side yourself.

## Step 2: Get both reviews, apart

Each review is done without seeing the other, or the second one just agrees with the first.

- **Ponytail:** start a fresh subagent and tell it to run the chosen Ponytail skill on the scope and return its report word for word. A subagent keeps Ponytail's file reading out of this context. If it comes back long, read it through headroom (see IC mode). No subagent tool: run the Ponytail skill here, after grug's pass.
- **Grug:** do the IC review on the same scope, comments included. Keep it as notes; do not print it yet.

If the user already has a Ponytail report in this conversation for the same scope, use it and skip the subagent.

## Step 3: The talk

Go through every finding from both sides once.

For each Ponytail finding, grug says one of:
- **Keep:** the problem is real and the fix is already the smallest one.
- **Shrink:** the problem is real, the fix is bigger than it needs to be. Name the smaller fix. Best is a fix that deletes the code that needed guarding.
- **Club:** no concrete case that bites at the load this project really has, or the fix costs more than the problem. Say which.

For each grug finding, apply Ponytail's bar: is there a concrete case where it goes wrong or costs someone time? No case, drop it.

Rules of the talk:
- A bug, a security hole or data loss is never clubbed for being extra code. Grug may only shrink its fix.
- Every verdict points at real lines grug read. Open the file before clubbing; do not club from the summary.
- Where grug shrinks or clubs, send the objections to the Ponytail subagent once and take its answer. One round only. If they still disagree, the item goes on the list under "Your call" with both positions in a line each.
- Two findings about the same lines become one item.

## Step 4: Write the output

In this order:

1. **Scope:** one line: what was reviewed and which Ponytail skill was used.
2. **Complexity Demon Score:** as in IC mode, one line.
3. **The list:** the fixes to implement, numbered, most important first (bugs, then cheap fixes, then structural ones). Each item is short:
   - what is wrong, in one sentence, with `file:line`
   - the fix, the smallest one that survived
   - who raised it: Ponytail, Grug, or both
   Nothing goes on the list that either reviewer could not defend. A short list is the point. Zero items is a fine answer.
4. **Your call:** items they could not settle, each with Ponytail's position and grug's in one line. Skip if empty.
5. **Dropped:** one line each: what it was and why it was dropped. So the user can overrule.
6. **How the talk went:** a short transcript, like two people at a desk. 6 to 14 lines, `**Ponytail:**` and `**Grug:**` taking turns. It must follow what really happened in Step 3: who raised what, who gave way, and why. Ponytail speaks plainly; grug speaks as grug. No invented arguments, no jokes that carry no substance.
7. **Not checked:** one line, if something mattered and neither could check it.

### Output template

```
**Scope:** <what was reviewed>, with <ponytail-review | ponytail-audit>

## Complexity Demon Score: X/10 - <Tier Name>
<one-line justification>

### The list
1. **<what is wrong>** (`path/file.py:L10`) - <smallest fix>. Raised by <who>.
2. ...

### Your call
- **<item>:** Ponytail: <position>. Grug: <position>.

### Dropped
- <finding>: <why>

### How the talk went
**Ponytail:** <opens with the finding that matters most>
**Grug:** <agrees, shrinks or clubs, with the reason>
...

Not checked: <one line>
```

Lead mode lists fixes. It changes no code.
