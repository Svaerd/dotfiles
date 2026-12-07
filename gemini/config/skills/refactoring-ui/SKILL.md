---
name: refactoring-ui
description: On-demand sub-skill of design-workflow (load only when routed by design-workflow or explicitly requested by name). Practical UI design guidance from Refactoring UI. Trigger only when creating new pages or UI components, designing a design system (color, typography, spacing, dark mode), writing UI copy, or doing UI/UX design reviews. Do not trigger for small CSS bug fixes or non-visual tasks.
---

# Refactoring UI

## Core Philosophy

Every visual choice—color, size, spacing, weight—communicates hierarchy, not decoration. Start with too much whitespace, then tighten; start with less contrast, then add where needed. Ask first: **what should this feel like?** Move from strategy to execution.

> **Framework Agnostic:** Tailwind snippets (`@apply`, utilities) in `references/` are conceptual. Adapt to the target stack (Vanilla CSS, CSS Modules, Tailwind, etc.).

## Reference Routing

Read only what the task needs:
- `references/design-thinking.md` — New pages, redesigns, layouts (personality, domain anchors, content-first, density, nav).
- `references/color-typography.md` — Palettes, HSL saturation, hierarchy, type scale, spacing, alignment, dark mode.
- `references/components-forms.md` — Cards, navs, buttons, tables, forms, shadows, icons, empty states, responsive, a11y, motion.
- `references/copywriting.md` — Headlines, CTAs, microcopy, UI prose.
- `scripts/contrast-check.py` — Run `python3 scripts/contrast-check.py "#fg" "#bg"` to verify WCAG contrast.

## Breaking AI Defaults

Avoid the 8 statistical AI defaults:
1. **Purple/blue gradients** → Solid colors or subtle texture; gradients for tiny accents only.
2. **Max radius (`rounded-2xl`/`full`)** → Match personality (4–6px formal, 8–12px moderate); full only for avatars/tags.
3. **Generic SaaS hero** → Show real product/use case or skip hero; clear headline + focused CTA.
4. **3-card grid** → Match content: icon list, comparison table, or single quote.
5. **Shadows everywhere** → Use borders, tint, or whitespace; shadows only for floating layers.
6. **Default indigo/violet** → Pick hue by domain psychology, mute saturation 20–40%.
7. **SaaS template for all apps** → Build around user workflows, not hero → grid → testimonials.
8. **Uniform rhythm** → Vary section gaps (~48px related, ~96px topic shifts).

**AI Gut-Check:** *"Would a developer guess an AI made this?"* If yes, replace the most generic palette or layout choice.

## Design Audit Checklist

- **Personality:** Intentional quadrant; domain-fit palette; no AI giveaways.
- **Copy:** Sounds human aloud; ≤1 em-dash/paragraph; no clichés/intensifiers; concrete CTA verbs.
- **Hierarchy:** Primary action clear in 2s; clear primary/secondary/tertiary contrast; de-emphasized labels.
- **Typography:** Modular scale; 45–75ch width; tight heading / relaxed body line-height.
- **Color:** No `#000`/`#fff`; tinted grays; WCAG AA (4.5:1 body, 3:1 large/UI).
- **Spacing:** 4/8px scale; tight groups, separated sections; generous padding.
- **Components:** Styled for context (density, role), not one generic card/button.
- **Responsive:** Works at 320px; ≥44×44px tap targets; scaled mobile headings.
- **A11y:** Visible focus rings; never color-only meaning; semantic HTML.

## Common Mistakes

1. Too many font sizes
2. Weak hierarchy contrast
3. Cramped spacing
4. Pure black text
5. Border-heavy UI
6. Off-scale spacing
7. Desktop-first thinking
8. Arbitrary magic numbers
9. Removing focus outlines
10. Over-animating (>500ms)
11. Default purple/blue gradients
12. Identical cards everywhere
13. Purposeless colors
14. SaaS template everywhere
15. Layout before content
