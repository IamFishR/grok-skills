# Design resources (saved when Rakesh says "remember")

Each entry: link, what it is, how we use it.

## 2026-10-29 · Grok Imagine Prompting Guide (Inside Episode 1: The Oath)
- Link: https://x.com/imagine/status/2115214583983935517
- What: Grok Imagine + Wonder Studios workflow for short films. Script, shot list, one canvas, character sheet (close-up, front, back on grey), locations, one locked look (camera, lens, film stock), keyframes first, video prompts in 7 blocks (camera, action, environment, physics, audio, SFX, constraints), middle keyframes. If a prompt fails, make it shorter.
- Use: store/marketing images and motion refs in Grok Imagine. For UI work, copy the process: state map first, locked tokens, compare takes side by side, perfect the still mockup before adding motion.

## 2026-10-29 · emil (@emilwidlund, Polar): product videos made in code
- Link: https://x.com/emilwidlund/status/2115213417539879300
- What: motion videos with no After Effects. Every frame is TypeScript in a browser on a timeline (thread explains how).
- Use: Grok Build makes promo videos in code (InFlow Play promo, QA Studio Pro CWS clip, portfolio reels) using real brand tokens and screens, so they're editable and re-runnable.

## 2026-10-30 · Android Skills v1.0.19 (official android/skills repo)
- Link: https://github.com/android/skills/releases/tag/v1.0.19
- Source post: https://x.com/nicolaou_nicos/status/2115839998024900874
- What: Google's official agent skills for Android, 36 in this release. Areas: Jetpack Compose (incl. Ink), Security (permissions), Testing (setup), Google Play (Engage SDK), Device AI (AppFunctions, LiteRT runtime), Identity (verified email), Wear OS (Wear Compose M3). v1.0.19 updated 9 of them.
- Use: reference for Grok Build prompts. HisabKitabh: android-permissions-security and testing-setup (SMS permissions, tests). MindfulWork: Play skills for store and policy work. InFlow v2: Compose patterns and on-device AI (AppFunctions, LiteRT). Not vendored or installed into grok-skills; that needs Rakesh's separate yes.

## 2026-11-24 · Uber: optimizing Uber's agent skills
- Link: https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/
- What: Uber: evals + cost levers for 5k agent skills (always-on/core/domain tiers, worker-on-cheaper-model, script-at-load, papercut bug reports)
- Use: playbook for keeping grok-skills lean as it grows. Tier skills (always-on rules vs core design skills vs per-product), run token-heavy worker steps on a cheaper model (fits the qwen-design rule, and only when Rakesh picks it), move fixed setup into scripts that run at load, and log small skill bugs as papercuts. Not vendored.

## 2026-11-25 · shadcn UI SDK (@uisdk) + AI SDK WebMCP · DEFAULT for web front-end
- Link: https://x.com/shadcn/status/2125396779591925850
- What: shadcn's UI SDK with the AI SDK's new WebMCP support. Components expose their own tools, so a model can drive the UI directly ("add two mugs") without screenshots or clicking.
- Use: Rakesh's default pick for any future web front-end (his words: "If we ever want front-end, we will use this."). Name it in Grok Build prompts for web UI: infloweb, the QA Studio Pro site, the portfolio. It helps UX, DX and agent experience at once. Pairs with Arc UI (shadcn-based). Not vendored.

## 2026-11-30 · Volkan: clean product palettes (Paper–Crimson)
- Link: https://x.com/volkanakielle/status/2127090722142892328
- What: Ten printed 50–900 colour scales that work as one product system: Paper (Canvas), Stone (Surface), Slate (Muted), Graphite (Ink), Indigo (Primary), Sky (Info), Coral (Accent), Amber (Warning), Sage (Success), Crimson (Danger). Rakesh (30 Nov 2026): always use these colours.
- Use: Fleet-wide colour source in `rules/DESIGN_RULES.md`. Always pick from these palettes. A product's DESIGN.md chooses the full system or a single scale. Check the contrast notes in that file before using a mid-step as body text (Coral, Sky, Amber and Sage featured fills fail or are large-text-only on Paper 50).
