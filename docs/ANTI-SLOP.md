# Anti-slop — prompts & solutions index

Living index so Rakesh (and bots) stop losing track. Skill: `skills/anti-slop-design/`.

## Sources we trust

| Source | Link | Use |
|---|---|---|
| Matt Dailey — How I Design with AI (pt 1) | https://x.com/reactiverobot/status/2092638003789439075 | Single surfaces, taste, remove chrome |
| Matt Dailey — How I Design with AI (pt 2) | https://x.com/reactiverobot/status/2115075879923765615 | Multi-surface agent features, ui-sweep, crux |
| Ref marketplace ref-skills / ui-sweep idea | https://github.com/ref-tools/marketplace/tree/main/plugins/ref-skills | State screenshot sweeps |
| design-taste-frontend (in this repo) | `skills/design-taste-frontend/` | Marketing/landing anti-slop art direction |
| verify-before-done (in this repo) | `skills/verify-before-done/` | Tests/build/screenshot before done; fresh-context review |
| code-review (in this repo) | `skills/code-review/` | Reviewer-side diff review; Important / Nit / Pre-existing |
| Addy Osmani — Claude Code team review | https://x.com/addyosmani/status/2114604912520921136 · https://claude.dev/blog/solving-code-review-at-anthropic/ | Continuous verify + risk-based human approval (adapt for Grok Build) |
| frontend-design (in this repo) | `skills/frontend-design/` | Distinctive visual direction |
| InFlow DESIGN.md brand | jet `#0A0A0A` + sunset `#FF6308` | Product tokens (not the blue defaults in DESIGN_RULES for other apps) |

## Solutions that work for us

1. **Understand → rough-in → sweep → crux → dogfood → ship** (see SKILL.md). Never skip understand.
2. **Small-step Grok Build prompts** — one screen group at a time; Rakesh pastes screenshots before the next group.
3. **Remove is the default** — agents invent badges/metadata; cut first.
4. **Crux surfaces get HTML focus** — Today, Quick capture, vault lock for InFlow.
5. **Every state required** — default / empty / loading / error (locked/offline when relevant).
6. **qwen-design only when Rakesh asks** — large token dumps may *suggest* `grok -m qwen-design`; default stays grok-4.6.
7. **Verify before done** — run checks, show output, then fresh-context review (`verify-before-done`). Agent LGTM ≠ Rakesh yes.

## Ready prompts

Copy from `skills/anti-slop-design/SKILL.md` → Prompt patterns A–D:
- A Feature understanding
- B Rough-in one screen group
- C State sweep / anti-slop pass
- D Crux polish
- E–G also in `verify-before-done` (verify now / fresh review / simplify)

## InFlow status (anti-slop lens)

- Step 1 UX.md done (surface map).
- Step 2 mockups: Today / Quick capture / Inbox — awaiting Rakesh screenshots before next group.
- Next: run Prompt C on Step 2 screenshots, then Prompt B for the next group; keep Prompt D for capture + vault.

## Changelog

- 2026-10-28 — Added `anti-slop-design` skill + this index (ReactiveRobot pt1/pt2 + Rakesh workflow).
- 2026-10-28 — Added `verify-before-done` skill + `rules/VERIFY_RULES.md` (Addy / Claude Code team review → Grok Build practice).
