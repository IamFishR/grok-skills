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
Define them once as CSS variables / theme tokens (e.g. `--color-primary`). Check text contrast meets WCAG AA (4.5:1 body, 3:1 large text/UI); e.g. white on #1e63c8 is fine, #97b2de is not a text colour on white. From 30 Nov 2026, new work should pick from the [Fleet colour palettes](#fleet-colour-palettes) instead of inventing new hexes. The table above remains for products that have not yet chosen a fleet palette in their DESIGN.md.

## Fleet colour palettes

Source: [Volkan, 29 Nov 2026](https://x.com/volkanakielle/status/2127090722142892328). Rakesh (30 Nov 2026): "These combination are so good we will always use these colors."

**Rule:** Always pick colours from these ten palettes. They are one coordinated system; the source names a role for each scale (Canvas, Surface, Muted, Ink, Primary, Info, Accent, Warning, Success, Danger). A product's DESIGN.md chooses the full system or a single scale. Project `DESIGN.md` tokens still win when they conflict.

Every hex below is printed on the source images (verified against a median sample of each swatch; JPEG samples can sit 1/255 off). Do not guess or restyle these values.

WCAG 2.x contrast: **4.5:1** for body text, **3.0:1** for large text and UI. Ratios are computed from the printed hexes.

### Coordinated system (recommended)

Use the ten scales together. Featured source steps are used as fills; where a featured step fails as body text, the table also lists the nearest passing text step from the same scale.

**Light**

| Role | Step | Hex | Contrast vs Paper 50 | On-colour (on the fill) |
|---|---|---|---|---|
| background | Paper 50 | `#F3F1EC` | — | — |
| surface | Stone 100 | `#EFEBE2` | cards. Featured Surface is Stone 200 `#DAD6CD` (tinted panels); Stone 50 `#FBF6ED` is a warmer raised surface | — |
| text | Graphite 900 | `#1F1E1C` | 14.76:1 AAA | — |
| primary | Indigo 600 | `#3A4FD1` | 5.78:1 AA (usable as text) | Paper 50 `#F3F1EC` 5.78:1 AA (added `#FFFFFF` is 6.52:1 AA) |
| accent (fill) | Coral 500 | `#E2664B` | 2.98:1 fail as text. Body text: Coral 600 `#B1432C` 5.02:1 AA | Graphite 900 `#1F1E1C` 4.95:1 AA |
| info (fill) | Sky 500 | `#4C93C9` | 2.94:1 fail as text. Body text: Sky 600 `#3071A1` 4.65:1 AA | Graphite 900 `#1F1E1C` 5.02:1 AA |
| warning (fill) | Amber 400 | `#E0A23A` | 1.98:1 fail as text. Body text: Amber 600 `#906102` 4.77:1 AA | Graphite 900 `#1F1E1C` 7.45:1 AAA |
| success (fill) | Sage 500 | `#6E8A6A` | 3.38:1 AA large/UI only. Body text: Sage 600 `#5B7457` 4.56:1 AA | No in-palette body pair (Sage 900 is 4.05:1). Use added `#0A0A0A` 5.19:1 AA |
| danger | Crimson 600 | `#C23B3B` | 4.67:1 AA (usable as text) | Paper 50 `#F3F1EC` 4.67:1 AA (added `#FFFFFF` is 5.27:1 AA) |
| secondary / muted fill | Slate 600 | `#6B6F76` | 4.47:1 AA large/UI only. Body text: Slate 700 `#4F5359` 6.85:1 AA | — |
| border | Slate 300 | `#B9BEC6` | decorative, not text | — |

**Dark** (page background is Graphite 900, the system's own darkest ink; no added black). Featured Indigo 600 is 2.55:1 on Graphite 900 (fail) — use Indigo 400 as the dark primary.

| Role | Step | Hex | Contrast vs Graphite 900 | On-colour (on the fill) |
|---|---|---|---|---|
| background | Graphite 900 | `#1F1E1C` | — | — |
| surface | Graphite 800 | `#3B3A38` | text on surface 10.07:1 AAA | — |
| text | Paper 50 | `#F3F1EC` | 14.76:1 AAA | — |
| primary | Indigo 400 | `#7E9AFF` | 6.31:1 AA | Graphite 900 `#1F1E1C` 6.31:1 AA (Paper 50 fails on this fill) |
| accent | Coral 400 | `#EC7E65` | 6.14:1 AA | Graphite 900 `#1F1E1C` 6.14:1 AA |
| info | Sky 400 | `#6BA8D9` | 6.53:1 AA | Graphite 900 `#1F1E1C` 6.53:1 AA |
| warning | Amber 400 | `#E0A23A` | 7.45:1 AAA | Graphite 900 `#1F1E1C` 7.45:1 AAA |
| success | Sage 400 | `#90AA8D` | 6.60:1 AA | Graphite 900 `#1F1E1C` 6.60:1 AA |
| danger | Crimson 400 | `#F17771` | 6.04:1 AA | Graphite 900 `#1F1E1C` 6.04:1 AA |
| secondary | Slate 400 | `#9DA2A9` | 6.48:1 AA | — |
| muted | Slate 500 | `#82868E` | 4.56:1 AA | — |
| border | Slate 700 | `#4F5359` | decorative, not text | — |

### Single-scale use (P01–P10)

If a product uses one scale alone: light background 50, surface 100, text 900, border/muted 300; dark background 900, surface 800, text 50, border/muted 700 (the dark background is that scale's own 900). Neutral scales use 800 / 200 as primary (light / dark). Chromatic scales use the source featured step as the primary fill; where that fill fails as text on the background, use the nearest passing step below.

On-primary text is 50 or 900 from the same scale, except Sage (see P09).

#### P01 Paper (Canvas) — featured 50 `#F3F1EC`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#F3F1EC` | `#EDEBE6` | `#D9D7D2` | `#BFBDB9` | `#A3A19D` | `#888681` | `#6D6C67` | `#54524E` | `#3C3A36` | `#252420` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#F3F1EC` | 100 `#EDEBE6` | 900 `#252420` | 800 `#3C3A36` | 600 `#6D6C67` | 300 `#BFBDB9` | 50 `#F3F1EC` |
| Dark | 900 `#252420` | 800 `#3C3A36` | 50 `#F3F1EC` | 200 `#D9D7D2` | 400 `#A3A19D` | 700 `#54524E` | 900 `#252420` |

Contrast: all four checks pass AAA in both themes (text on bg 13.76:1, text on surface 13.04 light / 10.05 dark, primary on bg 10.05 light / 10.80 dark, on-primary 10.05 light / 10.80 dark).

#### P02 Stone (Surface) — featured 200 `#DAD6CD`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#FBF6ED` | `#EFEBE2` | `#DAD6CD` | `#C1BDB5` | `#A5A199` | `#89867E` | `#6F6B63` | `#56524B` | `#3D3A33` | `#27241D` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#FBF6ED` | 100 `#EFEBE2` | 900 `#27241D` | 800 `#3D3A33` | 600 `#6F6B63` | 300 `#C1BDB5` | 50 `#FBF6ED` |
| Dark | 900 `#27241D` | 800 `#3D3A33` | 50 `#FBF6ED` | 200 `#DAD6CD` | 400 `#A5A199` | 700 `#56524B` | 900 `#27241D` |

Contrast: all four checks pass AAA in both themes (text on bg 14.38:1, text on surface 13.01 light / 10.54 dark, primary on bg 10.54 light / 10.68 dark).

#### P03 Slate (Muted) — featured 600 `#6B6F76`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#F3F7FE` | `#E7EBF3` | `#D3D8E0` | `#B9BEC6` | `#9DA2A9` | `#82868E` | `#6B6F76` | `#4F5359` | `#373B41` | `#21242A` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#F3F7FE` | 100 `#E7EBF3` | 900 `#21242A` | 800 `#373B41` | 600 `#6B6F76` | 300 `#B9BEC6` | 50 `#F3F7FE` |
| Dark | 900 `#21242A` | 800 `#373B41` | 50 `#F3F7FE` | 200 `#D3D8E0` | 400 `#9DA2A9` | 700 `#4F5359` | 900 `#21242A` |

Contrast: all four checks pass AAA in both themes (text on bg 14.47:1, text on surface 13.01 light / 10.48 dark, primary on bg 10.48 light / 10.86 dark). Featured 600 as secondary on light bg is 4.70:1 AA when used inside this scale (50 is slightly cooler/lighter than Paper 50). On Paper 50 in the coordinated system it is 4.47:1 (large/UI only).

#### P04 Graphite (Ink) — featured 900 `#1F1E1C`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#F8F7F4` | `#ECEBE8` | `#D9D7D4` | `#BFBDBB` | `#A3A19F` | `#878683` | `#6D6C69` | `#535250` | `#3B3A38` | `#1F1E1C` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#F8F7F4` | 100 `#ECEBE8` | 900 `#1F1E1C` | 800 `#3B3A38` | 600 `#6D6C69` | 300 `#BFBDBB` | 50 `#F8F7F4` |
| Dark | 900 `#1F1E1C` | 800 `#3B3A38` | 50 `#F8F7F4` | 200 `#D9D7D4` | 400 `#A3A19F` | 700 `#535250` | 900 `#1F1E1C` |

Contrast: all four checks pass AAA in both themes (text on bg 15.55:1, text on surface 13.97 light / 10.61 dark, primary on bg 10.61 light / 11.60 dark).

#### P05 Indigo (Primary) — featured 600 `#3A4FD1`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#F4F7FF` | `#E4EBFE` | `#C9D6FE` | `#A5BBFF` | `#7E9AFF` | `#5B78FA` | `#3A4FD1` | `#3245AC` | `#202E84` | `#10175F` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#F4F7FF` | 100 `#E4EBFE` | 900 `#10175F` | 600 `#3A4FD1` | 400 `#7E9AFF` | 300 `#A5BBFF` | 50 `#F4F7FF` |
| Dark | 900 `#10175F` | 800 `#202E84` | 50 `#F4F7FF` | 600 `#3A4FD1` | 300 `#A5BBFF` | 700 `#3245AC` | 50 `#F4F7FF` |

Contrast, light: text on bg 14.96:1 AAA, text on surface 13.45:1 AAA, primary on bg 6.09:1 AA, on-primary 6.09:1 AA. Dark: text on bg 14.96:1 AAA, text on surface 10.98:1 AAA, on-primary 6.09:1 AA. **Primary on dark bg 2.46:1 fail.** Use Indigo 400 `#7E9AFF` 6.07:1 for body text, or Indigo 500 `#5B78FA` 4.21:1 for large text/UI.

#### P06 Sky (Info) — featured 500 `#4C93C9`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#F0F8FE` | `#DBEEFE` | `#B5DDFF` | `#8EC4F1` | `#6BA8D9` | `#4C93C9` | `#3071A1` | `#1E5780` | `#0A3E60` | `#01263F` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#F0F8FE` | 100 `#DBEEFE` | 900 `#01263F` | 500 `#4C93C9` | 700 `#1E5780` | 300 `#8EC4F1` | 900 `#01263F` |
| Dark | 900 `#01263F` | 800 `#0A3E60` | 50 `#F0F8FE` | 500 `#4C93C9` | 300 `#8EC4F1` | 700 `#1E5780` | 900 `#01263F` |

Contrast, light: text on bg 14.49:1 AAA, text on surface 13.09:1 AAA, on-primary 4.68:1 AA. **Primary on light bg 3.09:1 AA large/UI only.** Body text: Sky 600 `#3071A1` 4.89:1. Dark: all four checks pass AA or better (primary on bg 4.68:1 AA).

#### P07 Coral (Accent) — featured 500 `#E2664B`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#FFF4F1` | `#FFE4DE` | `#FEC9BD` | `#FFA28C` | `#EC7E65` | `#E2664B` | `#B1432C` | `#8D2E1A` | `#6A1A08` | `#470A01` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#FFF4F1` | 100 `#FFE4DE` | 900 `#470A01` | 500 `#E2664B` | 700 `#8D2E1A` | 300 `#FFA28C` | 900 `#470A01` |
| Dark | 900 `#470A01` | 800 `#6A1A08` | 50 `#FFF4F1` | 500 `#E2664B` | 300 `#FFA28C` | 700 `#8D2E1A` | 900 `#470A01` |

Contrast, light: text on bg 14.84:1 AAA, text on surface 13.27:1 AAA, on-primary 4.75:1 AA. **Primary on light bg 3.12:1 AA large/UI only.** Body text: Coral 600 `#B1432C` 5.25:1. Dark: all four checks pass AA or better (primary on bg 4.75:1 AA).

#### P08 Amber (Warning) — featured 400 `#E0A23A`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#FFF5E8` | `#FFE7C7` | `#FCD090` | `#E5B46C` | `#E0A23A` | `#B27901` | `#906102` | `#6F4A03` | `#503400` | `#332001` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#FFF5E8` | 100 `#FFE7C7` | 900 `#332001` | 400 `#E0A23A` | 700 `#6F4A03` | 300 `#E5B46C` | 900 `#332001` |
| Dark | 900 `#332001` | 800 `#503400` | 50 `#FFF5E8` | 400 `#E0A23A` | 200 `#FCD090` | 700 `#6F4A03` | 900 `#332001` |

Contrast, light: text on bg 14.45:1 AAA, text on surface 12.99:1 AAA, on-primary 6.97:1 AA. **Primary on light bg 2.07:1 fail.** Body text: Amber 600 `#906102` 5.00:1; large text/UI: Amber 500 `#B27901` 3.46:1. Dark: all four checks pass AA or better (primary on bg 6.97:1 AA).

#### P09 Sage (Success) — featured 500 `#6E8A6A`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#EBFDE8` | `#DEF2DB` | `#CADFC6` | `#AEC5AB` | `#90AA8D` | `#6E8A6A` | `#5B7457` | `#445941` | `#2E402C` | `#1A2818` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#EBFDE8` | 100 `#DEF2DB` | 900 `#1A2818` | 500 `#6E8A6A` | 700 `#445941` | 300 `#AEC5AB` | added `#0A0A0A` |
| Dark | 900 `#1A2818` | 800 `#2E402C` | 50 `#EBFDE8` | 500 `#6E8A6A` | 300 `#AEC5AB` | 700 `#445941` | added `#0A0A0A` |

Contrast, light: text on bg 14.51:1 AAA, text on surface 13.10:1 AAA. **Primary on light bg 3.59:1 AA large/UI only.** Body text: Sage 600 `#5B7457` 4.84:1. Dark: text on bg 14.51:1 AAA, text on surface 10.47:1 AAA. **Primary on dark bg 4.05:1 AA large/UI only.** Body text: Sage 400 `#90AA8D` 6.12:1. **On-primary:** no in-palette pair reaches 4.5:1 (Sage 900 is 4.05:1, Sage 50 is 3.59:1). Use added `#0A0A0A` 5.19:1 AA (labelled addition). White is only 3.81:1 (large/UI).

#### P10 Crimson (Danger) — featured 600 `#C23B3B`

| 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|
| `#FEF4F3` | `#FFE4E1` | `#FFC8C3` | `#FFA099` | `#F17771` | `#D95450` | `#C23B3B` | `#912727` | `#6D1216` | `#4A0107` |

| Theme | background | surface | text | primary | secondary | border/muted | on-primary |
|---|---|---|---|---|---|---|---|
| Light | 50 `#FEF4F3` | 100 `#FFE4E1` | 900 `#4A0107` | 600 `#C23B3B` | 400 `#F17771` | 300 `#FFA099` | 50 `#FEF4F3` |
| Dark | 900 `#4A0107` | 800 `#6D1216` | 50 `#FEF4F3` | 600 `#C23B3B` | 300 `#FFA099` | 700 `#912727` | 50 `#FEF4F3` |

Contrast, light: all four checks pass AA or better (text on bg 14.98:1 AAA, text on surface 13.43:1 AAA, primary on bg 4.88:1 AA, on-primary 4.88:1 AA). Dark: text on bg 14.98:1 AAA, text on surface 11.12:1 AAA, on-primary 4.88:1 AA. **Primary on dark bg 3.07:1 AA large/UI only.** Body text: Crimson 400 `#F17771` 5.87:1.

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
