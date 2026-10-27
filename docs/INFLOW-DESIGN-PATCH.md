# Ready patch for InFlow `design/DESIGN.md` (apply via Grok Build — do not commit from bots)

Paste this prompt in the InFlow v2 repo when Rakesh asks:

```
Edit design/DESIGN.md only. Do not touch code or mockups.

1. Colour: replace indigo/teal suggestion with brand jet #0A0A0A + sunset #FF6308.
   Rules: orange fills use jet text; light-theme orange links/text #C24A00; never white on #FF6308; dark theme may use #FF6308 as-is.
2. Add section "## Anti-slop (agent builds)" with these bullets:
   - Understand surfaces + states in UX.md before multi-screen prompts
   - One screen group at a time; wait for screenshot review before the next
   - Every screen needs default / empty / loading / error
   - Remove chrome/metadata first; agents invent extras
   - Crux surfaces (Today, Quick capture, vault lock) get a focused HTML pass
   - Load skill anti-slop-design from ~/.grok/skills when doing multi-surface UI
3. Add section "## Verify before done" with:
   - Run/show evidence (build, lint, or screenshot) before claiming done
   - Fresh-context review on non-trivial diffs (skill verify-before-done)
   - Ask Rakesh before commit / push / Play upload
4. Add inspiration links:
   - https://x.com/reactiverobot/status/2092638003789439075
   - https://x.com/reactiverobot/status/2115075879923765615
   - https://x.com/addyosmani/status/2114604912520921136
   - https://claude.dev/blog/solving-code-review-at-anthropic/
5. Stop. Show the diff. Do not commit.
```
