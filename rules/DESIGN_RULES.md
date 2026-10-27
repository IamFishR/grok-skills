# Design & UX Rules (Rakesh Jadhav) — apply to EVERY build

User experience comes first. Rakesh is not a designer, so you own design quality: never ship generic "AI-looking" UI.

## Brand colours (use these; do not invent others for brand roles)
| Token | Hex | Use |
|---|---|---|
| primary | #1e63c8 | primary buttons, links, active states, key accents |
| dark | #131314 | main text, dark backgrounds/headers |
| light-blue | #97b2de | secondary accents, borders, hover tints, illustrations |
| success | #19834e | success states, confirmations, positive badges |
| surface | #eaf1ff | page/card backgrounds, subtle panels |
Define them once as CSS variables / theme tokens (e.g. `--color-primary`). Check text contrast meets WCAG AA (4.5:1 body, 3:1 large text/UI); e.g. white on #1e63c8 is fine, #97b2de is not a text colour on white.

## Installed skills (in ~/.grok/skills) — load the relevant one before UI work
- **frontend-design** (Anthropic): pick a clear, intentional aesthetic direction; distinctive typography; no generic templates.
- **design-taste-frontend** (taste-skill): anti-slop art direction for landing/marketing pages; look-and-fix loop on screenshots.
- **ui-ux-pro-max**: styles, palettes, font pairings and UX rules per stack; use for app screens and dashboards.
- **web-design-guidelines** (Vercel): audit finished UI against the Web Interface Guidelines before calling a task done.
- **accessibility-compliance** (wshobson): WCAG 2.2 AA, semantic HTML, ARIA, full keyboard navigation, focus states.
- **anti-slop-design** (in-house): multi-surface agent features — understand → rough-in → state sweep → crux polish → dogfood. Remove chrome first. See `docs/ANTI-SLOP.md`.

## Non-negotiables
1. UX first: the main task must be obvious and reachable in the fewest steps; clear empty, loading, error and success states.
2. Consistent spacing scale (4/8px), max 2 font families, clear type hierarchy.
3. Accessible: labels on every input, visible focus rings, alt text, 44px touch targets, respects prefers-reduced-motion.
4. Responsive: works at 360px mobile up to wide desktop.
5. Microcopy is short, plain and helpful.
6. Before finishing any UI task, self-review against web-design-guidelines + accessibility-compliance and fix issues.


## Anti-slop (complex features)
Follow `anti-slop-design` when a change touches more than one screen:
1. Map surfaces + states before any multi-screen prompt.
2. Rough-in, then skim the agent path for surprises.
3. Eyes on every state; **remove** before add.
4. Zoom into 1–3 crux surfaces (HTML / focused pass).
5. Dogfood with before/after notes; ship and learn.
Project `DESIGN.md` tokens win over the brand table above when they conflict (e.g. InFlow jet + sunset).
