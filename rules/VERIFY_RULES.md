# Verify & review rules (Rakesh) — apply before claiming done

Adapted for Grok Build from continuous verify + fresh-context review practice
(Addy Osmani / Claude Code team write-up). Not a substitute for Anthropic's PR product.

1. **Verify before done.** Run build/lint/test or show a screenshot. Paste the evidence. Do not say "done" from prose alone.
2. **Fresh pass.** For non-trivial diffs, get a second Grok Build turn (or teammate bot) to review the diff with only intent + files + AGENTS.md/REVIEW.md.
3. **Load `verify-before-done`** when finishing a task; load `anti-slop-design` when UI spans multiple surfaces.
4. **Short conventions.** AGENTS.md ~12 lines with real commands. REVIEW.md: what failure looks like, cap nits, file:line evidence.
5. **Risk sets the bar.** Low / medium / high — Rakesh's explicit yes still required for commit, push, publish, deploy, prod DB, or send (global rules).
6. **Converge.** Cap fix↔review loops (~3). Then re-review only the new diff. Fix bug classes, not single lines.
7. **Encode repeats.** Recurring review nits → AGENTS.md, REVIEW.md, skill, or lint — not another reminder.

See `skills/verify-before-done/SKILL.md` and `docs/ANTI-SLOP.md`.
Reviewers follow `skills/code-review/SKILL.md` (diff-only; do not edit).
