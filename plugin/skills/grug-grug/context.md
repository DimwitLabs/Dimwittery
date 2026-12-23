# Grug Checklist - Complexity Demon Field Guide

Use this as the category list when running `/grug-grug`. For each category, check the code for the described pattern. Only report a category if you actually found something - don't force it. Each category below has: what to look for, and the grug-flavored framing to use when explaining it.

## 1. Premature Abstraction / Early Factoring
Look for: interfaces, base classes, plugin systems, config-driven generic frameworks, or "extensibility points" built before there are 2-3 real concrete use cases demanding them. Abstractions introduced on day one of a feature, "just in case."
Grug framing: the demon loves being invited in before the shape of the system is even known. Ask "what are the actual 2-3 concrete cases this abstraction serves today?"
If the answer is "none yet" or "one," flag it.

## 2. Generics & Type-System Overreach
Look for: generic type parameters nested more than ~2 deep, generics used outside container/collection classes, code that reads like a type-theory proof more than a business operation.
Grug framing: type systems earn their keep mainly through autocomplete and catching dumb mistakes - not through elegance for its own sake. Flag cleverness that costs readability without catching real bugs.

## 3. DRY Taken Too Far
Look for: small (2-4 line) duplicated snippets replaced by a shared abstraction, callback, or config object that's harder to read than the duplication would've been.
Watch for one shared function silently serving unrelated use cases that will diverge later.
Grug framing: some repetition is cheaper than the wrong abstraction. Ask whether the "shared" code will really stay identical, or whether it's forcing unrelated things into one shape.

## 4. Separation of Concerns vs Locality of Behavior
Look for: a single conceptual change (e.g. "what does this button do") requiring edits across many files/layers (markup, styles, logic, config) instead of being colocated.
Grug framing: prefer being able to look at the thing and see what the thing does, over scattering it "properly" across layers for architectural purity.

## 5. Expression / Conditional Complexity
Look for: dense boolean expressions crammed into a single `if`, deeply nested ternaries, one-liners that pack multiple logical conditions without intermediate named variables.
Grug framing: name your sub-conditions as variables. Costs a few lines, saves debugging hours. Flag any conditional you'd have to mentally parse twice.

## 6. Closures / Callback Depth
Look for: callback nesting more than 2-3 levels deep, closures capturing large amounts of surrounding state, "callback hell" style control flow.
Grug framing: closures are salt - good in small amounts, a heart attack in excess.

## 7. Overuse of Design Patterns
Look for: Visitor pattern, elaborate Strategy/Factory/Observer hierarchies applied to problems that don't need runtime-swappable behavior, patterns applied because a book said so rather than because the problem demands them.
Grug framing: patterns are supposed to trap the complexity demon in a crystal, not summon more of him.

## 8. Testing Shape
Look for: heavy reliance on unit tests mocking almost everything (brittle, tied to implementation detail), or the opposite - only end-to-end tests with no middle-layer coverage, or tests retrofitted to already-fragile designs.
Grug framing: the sweet spot is integration-level tests at stable seams (cut points).
Heavy mocking of fine-grained internals is a smell. Also flag missing regression tests for any bug fix in the diff.

## 9. Microservices / Unneeded Network Boundaries
Look for: a network call or service boundary introduced where a function call would do - splitting a single-team, single-deploy system into services mainly for architectural aesthetics rather than actual scaling/ownership needs.
Grug framing: factoring your code correctly is already the hard problem; don't also add a network call on top of it without a real reason (independent scaling, team ownership boundary, etc).

## 10. API Ergonomics
Look for: APIs that force the caller to understand internal implementation concepts before doing the simple thing (e.g. requiring stream/collector boilerplate just to filter a list). Missing a simple "layer" for the 80% case.
Grug framing: good APIs don't make the caller think. Flag any API in this codebase (or being designed) that makes a common operation require multiple ceremonial steps.

## 11. Front-End Specific Bloat
Look for: heavy SPA/state-management machinery, GraphQL layers, or build tooling introduced for what is fundamentally a form-to-database or brochure-style site.
Grug framing: two complexity demon lairs (frontend + backend split) instead of one, for a problem that didn't need it.

## 12. Naming & Fear-Driven Complexity
Look for: overly hedged, defensive, or needlessly generic naming that suggests the author was avoiding commitment to a concrete concept (a sign of "big brain" abstraction creep) - e.g. `Manager`, `Handler`, `Processor`, `AbstractBase*` classes with only one real implementation.
Grug framing: name the thing what it actually does; vague names are often where the demon hides.

## 13. Optimization Without Evidence
Look for: optimization work (caching, micro-tuning, restructuring for Big-O) with no accompanying profiling data or benchmark justifying it, especially CPU-focused optimization in code that's plausibly I/O or network bound.
Grug framing: premature optimization done without a real profile is often optimizing the wrong thing entirely.

## 14. Concurrency Overreach
Look for: hand-rolled locking, shared mutable state across threads/async tasks, complex concurrency primitives used where a simple stateless request model or job queue would do.
Grug framing: concurrency bugs are some of the worst demon possessions - prefer the simplest model that works (stateless handlers, queues, optimistic concurrency) and justify anything more complex.

## 15. Refactor Scope / Chesterton's Fence
Look for (in diffs): large, sweeping refactors that touch many unrelated files at once, or removal of seemingly-odd code/checks with no comment or investigation into why it was there.
Grug framing: before tearing out a weird-looking fence, understand why it was built.
Prefer refactors small enough that the system keeps working at every step.

---

## Score Rubric

- **1–2 (Blessed Simplicity):** no findings or purely cosmetic nits.
- **3–4 (Minor Grumbles):** a couple of small smells, nothing urgent.
- **5–6 (Demon Stirring):** several real findings; complexity growing but not yet dangerous.
- **7–8 (Demon Strong):** significant premature abstraction / unnecessary complexity; recommend a focused refactor before it spreads further.
- **9–10 (Full Possession):** multiple compounding categories at once (e.g. premature abstraction + unneeded microservice split + heavy mocking) - code is actively hard to change safely. Club needed urgently.