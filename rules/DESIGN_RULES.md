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
3. Accessible: labels on every input, visible focus rings, alt text, 48dp touch targets (48px on web), respects prefers-reduced-motion.
4. Responsive: works at 360px mobile up to wide desktop.
5. Microcopy is short, plain and helpful.
6. Before finishing any UI task, self-review against web-design-guidelines + accessibility-compliance and fix issues.

## Consistency system (Rakesh, 15 Nov 2026), all products
Principle: consistency of size, style and behaviour.

Rules:
1. One icon library and one icon size app-wide.
2. Consistent row height, unless the design needs extra content in a row.
3. Every loading state (model load, sync, download) is its own screen or overlay with animation and proper state management, never inline on a selectable page.
4. One chip style everywhere. For example, chat-input chips and settings mode chips (Precise/Balanced/Creative) must match.
5. The expanded chat input uses the same button sizes as the rest of the app; only collapsed mode may shrink. The send button matches the plus and context-length buttons.
6. One button treatment per group: all outlined or all filled, never mixed.

## Component consistency
Buttons, chips, rows, and icons each have one defined size and style token. Reuse that token everywhere that role appears. Do not add a second size or style for the same component.

## Type scale
Default scale for shared UI (max two families; see non-negotiable 2). Sizes are CSS pixels; line-height is unitless.

| Role | Size | Line-height |
|---|---|---|
| Display | 32px | 1.2 |
| Title | 24px | 1.3 |
| Heading | 20px | 1.35 |
| Body | 16px | 1.5 |
| Label | 14px | 1.4 |
| Caption | 12px | 1.4 |

## Motion
Transitions run 150–250ms with a standard ease (ease-out to enter, ease-in to leave). This complements non-negotiable 3: when `prefers-reduced-motion` is set, drop movement and use an instant change or opacity only.

## Anti-slop (complex features)
Follow `anti-slop-design` when a change touches more than one screen:
1. Map surfaces + states before any multi-screen prompt.
2. Rough-in, then skim the agent path for surprises.
3. Eyes on every state; **remove** before add.
4. Zoom into 1–3 crux surfaces (HTML / focused pass).
5. Dogfood with before/after notes; ship and learn.
Project `DESIGN.md` tokens win over the brand table above when they conflict (e.g. InFlow jet + sunset).
