# grok-skills
Design/UX skills + global rules for Grok Build. Private repo, so the one-liners use the authenticated `gh` CLI.

macOS/Linux: `gh api repos/IamFishR/grok-skills/contents/install.sh -H "Accept: application/vnd.github.raw" | sh`
Windows (PowerShell): `gh api repos/IamFishR/grok-skills/contents/install.ps1 -H "Accept: application/vnd.github.raw" | Out-String | iex`
Re-run to update.

## Skills
| Skill | When |
|---|---|
| **anti-slop-design** | Multi-surface features with agents; kill AI chrome; Grok Build prompt patterns |
| **verify-before-done** | Verify (tests/build/screenshot) before claiming done; fresh-context review; risk-based approval |
| **code-review** | Reviewer-side diff review: stated intent, Important/Nit/Pre-existing, confirm before posting |
| **security-audit** | OPT-IN ONLY. Adversarial Staff+ deep/security audit; never auto-run on normal reviews |
| frontend-design | Distinctive visual direction (Anthropic) |
| design-taste-frontend | Landing/marketing anti-slop art direction |
| ui-ux-pro-max | App screens / dashboards styles & UX |
| web-design-guidelines | Audit finished UI (Vercel) |
| accessibility-compliance | WCAG 2.2 AA |
| Android (6): android-permissions-security, testing-setup, play-policy-insights, appfunctions, litert-lm, jetpack-compose-performance | HisabKitabh security/tests, Play policy, InFlow Compose + on-device AI (official android/skills) |

Anti-slop + verify index: [`docs/ANTI-SLOP.md`](docs/ANTI-SLOP.md)

## Rules
- `rules/DESIGN_RULES.md` — UX-first house rules
- `rules/VERIFY_RULES.md` — verify-before-done + fresh review
Installers copy every `rules/*.md` into `~/.grok/rules/`.

## Sources (pinned snapshots; original licences kept in each folder)
- frontend-design — anthropics/skills@dbd4588
- design-taste-frontend — Leonxlnx/taste-skill@f624f37 (skills/taste-skill)
- web-design-guidelines — vercel-labs/agent-skills@063bee9
- ui-ux-pro-max — nextlevelbuilder/ui-ux-pro-max-skill@56ea9cf
- accessibility-compliance — wshobson/agents@00cf9a1 (plugins/ui-design)
- anti-slop-design — in-house (2026-10-28), process from @reactiverobot Design-with-AI pt1/pt2 + Rakesh Grok Build workflow
- verify-before-done — in-house (2026-10-28), practice adapted from Addy Osmani / Claude Code team review write-up for Grok Build
- code-review — in-house (2026-11-17), reviewer-side process adapted from Addy Osmani et al. / Claude Code team code review post
- security-audit — prompt by @thekitze (2026-11-30), https://x.com/thekitze/status/2127462939192148337
- Android skills (6) — android/skills@6daa53e (v1.0.19, Apache-2.0)
