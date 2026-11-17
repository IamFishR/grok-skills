---
name: code-review
description: Reviewer-side code review for Grok Build. Use when reviewing a diff or PR, or when the user says "code review", "review this diff", "reviewer pass", "must-fix vs nit", or "don't edit, just review". Author-side checks stay in verify-before-done. Adapted from the Claude Code team review post, not Anthropic's PR product.
---

# Code review (reviewer)

Author-side verification and risk tiers are in `verify-before-done`. Do not repeat them here. This skill is only how a reviewer reads a diff.

**Article** (through Approval): Addy Osmani, Morgan Westlee Lunt, and Qing Wang — [How the Claude Code team does code review](https://claude.dev/blog/solving-code-review-at-anthropic/) (2026-10-15). **Rakesh's flow** is our adaptation, not from that post.

## Questions (article)

Read the diff against the repo and the stated intent, not in isolation.

1. Does it solve the stated problem?
2. Does it fit the system?
3. Does it break something else?

On a bug fix, look for the root cause.

## Findings (article)

Tag each finding **Important**, **Nit**, or **Pre-existing**. A pre-existing bug must not look like the author's fault. Drop findings that are only style, diagnostics, or cleanup. Every finding needs `file:line` evidence, not a guess from a name. The summary starts with a finding count, or says plainly "nothing to fix".

Confirm a finding is real before you report it. The article runs several agents hunting in parallel, then a voting group posts a finding only if enough agree it is real. Adapt that here: second-look the cited lines (or take a fresh pass) and drop anything you cannot confirm.

## Effort (article)

Match effort to risk. Quick pass on a routine change. Go deep where one missed bug is expensive.

## Convergence (article)

One CLI PR went through more than fifty review-and-fix rounds overnight. Cap at 3. After three rounds, step back and reconsider the approach. After the first few passes, re-review only the new diff. Flag the class of bug so every instance is fixed, not one line. Never repeat a finding already posted. Noise costs more when the author is an agent: a person can wave off a nit; an agent fixes it, which is another commit and another round.

## Repeated findings (article)

Fix a repeat at the source. The article uses `CLAUDE.md`, `REVIEW.md`, a skill, or a lint rule. Here, `AGENTS.md` fills the `CLAUDE.md` role. A short `REVIEW.md` says what failure looks like, caps nits, lists paths to skip, demands a file and line as evidence, and asks for a summary that starts with a count and says plainly when there is nothing to fix.

## Approval (article)

An agent's approval never replaces a required human's. An approval covers one specific commit. New commits the system cannot vouch for need approval again. Whoever directed the agent owns the change.

## Rakesh's flow (our adaptation, not from the article)

- OpenCode GLM builds.
- Grok Build reviews only the diff and does not edit files.
- Split the report into **MUST-FIX** (Important) and **NITS**. Tag **Pre-existing** so it is not the author's fault.
- GLM fixes the must-fixes.
- Grok Build edits only if GLM fails the same fix twice.
- The builder's cost cap is about $1 per task ($2 max).
- Round cap is 3.
- Commit, push, or publish only on Rakesh's explicit yes.

## Review prompt

```
Review ONLY this diff. Do not edit files.
Intent: <one line>.
Read it against the repo (and REVIEW.md if present), not in isolation.
Does it solve the stated intent, fit the system, or break something else?
On a bug fix, check the root cause.
Split into MUST-FIX (Important) and NITS. Tag Pre-existing separately.
Drop style and cleanup. Every finding needs file:line, confirmed on a second look.
Start with a finding count, or say "nothing to fix".
```
