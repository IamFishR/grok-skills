---
name: anti-slop-design
description: Process for designing complex multi-surface features with agents without AI slop. Use when building a feature that touches many screens, when the user says "slop", "AI-looking", "generic UI", "too much chrome", or asks how to design with Grok Build / agents across a whole feature. Complements design-taste-frontend (marketing pages) and frontend-design (visual direction). Not a style pack — a workflow.
---

# Anti-slop design (complex features)

Agents love padding UI with every field, badge, and metadata chip they can invent. This skill is the process that keeps that out of Rakesh's products (InFlow, QA Studio Pro, MindfulWork, Local Dev, portfolio).

Sources (read for depth, do not copy tone):
- Matt Dailey (@reactiverobot) — [How I Design with AI. (pt 1)](https://x.com/reactiverobot/status/2092638003789439075) — single surfaces
- Matt Dailey — [How I Design with AI. (pt 2)](https://x.com/reactiverobot/status/2115075879923765615) — multi-surface features
- Related: `/ui-sweep` idea (screenshot every state); Ref marketplace `ref-skills` — https://github.com/ref-tools/marketplace/tree/main/plugins/ref-skills

Also load when relevant: `frontend-design`, `design-taste-frontend` (landing only), `ui-ux-pro-max`, `web-design-guidelines`, `accessibility-compliance`.

## The 6 steps (do in order)

### 1. Understand before agents touch many surfaces
You cannot design what you do not understand.
- Map product surfaces the feature will touch (screens, sheets, chips, empty/loading/error).
- Write the user flows by hand first (or in UX.md). Ask hard questions about states and constraints.
- Do **not** start a multi-screen Grok Build / agent prompt until this map exists.
- If surprised mid-build by a technical or product decision → stop and return here.

### 2. Rough-in, then trace the agent's path
- Give a short scoped plan. Let the agent produce a working but ugly first pass.
- Skim every artifact (files, screens, diffs). Look for route surprises vs the plan.
- Major divergence = you are still on Step 1. Do not polish yet.

### 3. Zoom out — eyes on every state
Before shipping / calling a mockup group done:
- Require **every** user-visible state: default, empty, loading, error, success (and locked/offline where relevant).
- Prefer a screenshot sweep grouped by surface (agent click-through is fine).
- Quick skim first for surprises only. Then mark small fixes.
- **Default verb: remove.** Cut extraneous metadata, duplicate actions, and decorative chrome. Agents add; you subtract.

### 4. Zoom in on crux surfaces
- Pick the few interactions that make or break the feature (e.g. InFlow: Quick capture, Today, vault lock).
- Pull those into focused HTML mockups / Figma. Spend human taste here.
- Leave non-crux screens at "good enough + on-system" until crux is right.

### 5. Refine with real eyes
- Dogfood on staging / device / HTML click-through.
- Collect before/after notes (screenshot + one-line why). No unexplained tweaks.

### 6. Ship, learn, expect surprises
- Nothing is perfect. Ship the valuable core; users will find the missed interaction.
- Capture learnings back into DESIGN.md / this skill's "Prompt patterns" section below.

## Non-negotiables (Rakesh)
- UX first. 48dp targets. WCAG AA. Text scale to 200%. Every gesture has a visible button.
- Brand: use the **project** DESIGN.md tokens. InFlow = jet `#0A0A0A` + sunset `#FF6308` (never white text on `#FF6308`; light-theme orange links use `#C24A00`).
- HARD RULE: bots do not write product code/HTML/CSS — Grok Build does, only when Rakesh asks that exact change.
- Prefer short, small-step Grok Build prompts over one giant multi-surface dump.

## Prompt patterns (copy / adapt)

### A. Feature understanding (before mockups)
```
Read DESIGN.md + UX.md. Do not write UI yet.
For feature: <NAME>
1. List every surface and state the user can hit.
2. Write the happy path + 2 failure paths in plain steps.
3. Name the 1–3 crux surfaces.
4. List open questions only. Stop.
```

### B. Rough-in one screen group
```
Using DESIGN.md tokens and UX.md, build HTML mockups ONLY for: <screens>.
Include default / empty / loading / error for each.
No extra badges, counts, or metadata not in UX.md.
After: list files + anything you invented (must be empty or justified).
```

### C. State sweep / anti-slop pass
```
Open the mockups for <group>. For each screen, screenshot or list every state.
Flag: duplicated actions, unused chrome, metadata the user doesn't need, off-token colours.
Propose removals first, then at most 3 additions. Wait for yes before editing.
```

### D. Crux polish
```
Only <crux screen>. Improve hierarchy, thumb reach, and microcopy.
Do not touch other screens. Keep motion 150–250ms. Respect reduce-motion.
```

## Done checklist
- [ ] Surfaces + states mapped before multi-screen work
- [ ] Agent path skimmed for surprises
- [ ] Every state seen (or listed) on every surface in scope
- [ ] Removals applied before new chrome
- [ ] Crux surfaces got a focused pass
- [ ] Project DESIGN.md / UX.md updated with decisions
