---
name: verify-before-done
description: Continuous verify-before-done and fresh-context review for Grok Build. Use before claiming a task done, before commit/PR, after any non-trivial diff, or when the user says "review", "verify", "is it done", "check the diff", or "don't claim done yet". Practice adapted for Grok Build (not Anthropic's PR product). Complements anti-slop-design for UI.
---

# Verify before done (Grok Build)

Agents produce volume. Human time is scarce. Do not claim "done" from prose alone — show evidence, then get a fresh pass on the diff.

Sources (process ideas only; this skill is Grok Build practice, not a clone of Anthropic's Code Review product):
- Addy Osmani et al. — [How the Claude Code team does code review](https://claude.dev/blog/solving-code-review-at-anthropic/) (2026-10-15)
- Addy Osmani — [X post](https://x.com/addyosmani/status/2114604912520921136)
- Pair with `anti-slop-design` when the change is UI / multi-surface

## Before anyone else looks

1. **Give yourself something runnable.** Tests, build, lint, or a screenshot vs DESIGN.md / mockup. Prefer the project's real commands from AGENTS.md.
2. **Show the output.** Paste or attach what ran and what it returned. "Should work" is not verification.
3. **Fresh-context review.** Start a new Grok Build turn (or a second agent) with only: the task intent, the file list / diff, and AGENTS.md + REVIEW.md pointers. Ask: does this solve the problem, fit the system, break something else?
4. **Optional pass skills** (run when the diff is more than a typo):
   - **bugs** — hunt real defects / root cause
   - **simplify** — shrink the diff; remove dead paths
   - **e2e** — click or script the user path end to end
   - UI: also `web-design-guidelines` + `accessibility-compliance` + `anti-slop-design` state sweep

## Project files (keep short)

| File | Job |
|---|---|
| `AGENTS.md` | ~12 lines: stack, real build/lint/test commands, folders not to touch, ask-before commit/push/publish. Point out to longer docs. |
| `REVIEW.md` | What failure looks like here; cap nits; paths to skip; demand file:line evidence; summary starts with finding count or "nothing to fix". |
| `DESIGN.md` | Tokens + do/don't for UI. Lint when available (`npx -p @google/design.md designmd lint DESIGN.md`). |

When the same note keeps coming up in review, put the fix in AGENTS.md, REVIEW.md, a skill, or a lint rule — not another chat reminder.

## Risk-based human approval (Rakesh)

| Risk | Examples | Human |
|---|---|---|
| Low | Docs, copy, comment, additive behind a flag | Automated green may be enough; still ask before commit if global rules say so |
| Medium | Ordinary product / UI | Rakesh (or named owner) reviews evidence once |
| High | Auth, billing, release, CI, signing, store publish, prod DB, anything irreversible | Explicit yes for that exact action; two people when the path is sensitive |

- An agent's "LGTM" never replaces Rakesh's yes when rules require it.
- Whoever directed the agent owns the outcome ("you land it, you own it").
- Prefer small diffs, flags, and one-step revert over big bangs.

## Convergence (don't loop forever)

- Cap review↔fix rounds (suggest 3). After that, stop and reconsider the approach.
- Later rounds: review **new diff only**.
- Fix the **class** of bug, not one line.
- Never re-post the same finding.

## Done means

- [ ] Runnable check executed; output shown
- [ ] Fresh-context pass on the diff (or explicitly skipped with why)
- [ ] UI: every in-scope state seen / listed; anti-slop removals considered
- [ ] AGENTS.md / REVIEW.md / DESIGN.md updated if a convention changed
- [ ] Commit / push / publish only after Rakesh's explicit yes for that action

## Prompt patterns

### Verify now
```
Do not claim done. Run the project's build/lint/test (from AGENTS.md).
Show the exact commands and output. If UI, screenshot the changed screens
(default + empty + error if touched). List what you did NOT verify.
```

### Fresh-context review
```
New context. Intent: <one line>.
Read AGENTS.md and REVIEW.md if present. Review ONLY these paths:
<file list>
Answer: (1) solves intent? (2) breaks anything? (3) findings with file:line.
Cap nits. Start with finding count or "nothing to fix".
```

### Simplify pass
```
Shrink this diff. Remove dead code, unused flags, and drive-by refactors.
Do not add features. Show before/after line counts.
```
