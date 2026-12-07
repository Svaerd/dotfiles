# Components, Responsive Design, Forms, Accessibility & Motion

## Component Variation by Context

The same component type should look different depending on where it lives and what it's doing. A "card" on an e-commerce site and a "card" on a dashboard are fundamentally different designs that happen to share a name.

### The Principle

Before styling any component, ask: **"What is this component doing here?"** — not "What does a card/button/table look like?"

Context determines:
- Border treatment (none, subtle, prominent)
- Padding density (compact, standard, generous)
- Hover behavior (none, subtle lift, color change, expand)
- Content layout (vertical, horizontal, image-led, text-led)
- Visual weight (background, shadow, border, flat)

### Card Variations

**Product card** (e-commerce):
Image-dominant (60-70% of card height). Tight padding. Price visually prominent. Hover reveals quick-add or size selector. Border-radius matches brand personality.

**Stats card** (dashboard):
Number is the hero—large, bold, maybe colored by status. Compact padding. Optional sparkline or trend indicator. No hover effect needed. Minimal decoration; the data is the design.

**Profile card** (social/team directory):
Avatar-led. Can be horizontal layout (avatar left, info right). Action buttons inline (message, follow). Warmer, more personal treatment—maybe a subtle background color.

**Settings card** (admin/preferences):
Text-heavy, no imagery. Grouped with sibling cards in a stack. Toggle or input on the right. Minimal decoration—functional, not decorative. Consistent with form patterns.

**Content card** (blog, news, media):
Headline-dominant. Metadata (author, date, read time) de-emphasized. Generous whitespace. Hover may show a subtle underline on the title or a background shift. Image optional—not every content card needs a thumbnail.

### Navigation Variations

**Marketing site nav**: Minimal items (4-6 links). Often transparent, overlapping the hero. Logo left, CTA button right. May collapse to hamburger even on tablet for cleanliness.

**App dashboard nav**: Persistent sidebar. Icons paired with labels. Collapsible to icon-only for more content space. Active state clearly marked. Grouped sections with subtle dividers.

**Documentation nav**: Top bar for major sections or version selector. Left sidebar for the page tree with expandable/collapsible groups. "On this page" right sidebar for long documents.

**Mobile app nav**: Bottom tab bar with 3-5 items. Icons with short labels. Active state uses color, not just weight. Middle item can be a prominent action (compose, add). Avoid hamburger menus for primary navigation on mobile.

### Button Variations

**Dense data UI** (dashboards, tables, admin):
Smaller (text-sm, py-1.5 px-3). May be icon-only with tooltip. Ghost or outline style to reduce visual noise. Grouped buttons use a button group pattern.

**Marketing page**:
Larger (text-lg, py-3 px-8). Bold color fill. More horizontal padding for presence. May have an icon or arrow. Primary CTA is unmissable; secondary is clearly subordinate.

**Form context**:
Aligned with input heights. Same border-radius as inputs. Placed at the bottom-right of the form (or full-width on mobile). Submit button is primary; cancel is ghost/text-only.

**Destructive context**:
Muted by default—not screaming red. Use muted red text or outline style. On hover or in a confirmation dialog, the full red treatment appears. Never make destructive actions the most visually prominent element on the page.

### Table Variations

**Financial / numeric data**:
Right-aligned numbers for decimal alignment. Alternating row backgrounds for scannability. Compact row height. Fixed header on scroll. Monospace or tabular-nums font feature for number columns.

**Admin panel**:
Checkbox column for bulk selection. Action column with icon buttons or dropdown. Sortable column headers. Row hover highlights. Inline editing where appropriate.

**Comparison table** (pricing, features):
Highlighted "recommended" column. Sticky header row. Feature names in the left column. Check/cross icons for boolean features. Can alternate between rows and a card-based layout on mobile.

### The Component Context Checklist

Before styling any component, answer:

1. **What's the information density of this page?** (Sparse/moderate/dense → determines padding and size)
2. **What's the primary user action near this component?** (Component styling shouldn't compete with the main CTA)
3. **What personality did we establish?** (Formal components look different from casual ones)
4. **Is this the focus or supporting cast?** (Hero components get decoration; supporting components stay quiet)

---

## Mobile-First Responsive Design

### Why Mobile-First

Start with the mobile layout, then add complexity for larger screens. Benefits:
- Forces prioritization of content
- Simpler base styles
- Progressive enhancement (works everywhere, better on larger screens)

### Breakpoint Strategy

Don't design for specific devices. Use content-based breakpoints:
- Add a breakpoint when the layout breaks, not at arbitrary screen sizes
- Common ranges: ~640px (sm), ~768px (md), ~1024px (lg), ~1280px (xl)

### Mobile-First Patterns

**Start simple, enhance up:**

```css
/* Mobile: stack vertically */
.card-grid {
  display: grid;
  gap: 1rem;
}

/* Tablet+: 2 columns */
@media (min-width: 768px) {
  .card-grid { grid-template-columns: repeat(2, 1fr); }
}

/* Desktop: 3 columns */
@media (min-width: 1024px) {
  .card-grid { grid-template-columns: repeat(3, 1fr); }
}
```

### Touch Targets

Mobile buttons and interactive elements need adequate tap targets:
- **Minimum**: 44x44px (Apple HIG) or 48x48px (Material)
- Add padding to small elements to increase hit area without visual bulk

### Typography Scaling

Reduce heading sizes on mobile—there's less room for drama, and use relative units (`rem`) so browser zoom (up to 200%) works cleanly:

```css
h1 {
  font-size: 1.875rem; /* 30px mobile */
}

@media (min-width: 768px) {
  h1 { font-size: 2.5rem; } /* 40px tablet+ */
}

@media (min-width: 1024px) {
  h1 { font-size: 3rem; } /* 48px desktop */
}
```

### Mobile Layout Pitfalls to Avoid

- **No `100vh` traps**: Use `100dvh` (`min-h-dvh`) so mobile browser address bars don't clip bottom CTAs.
- **No horizontal scroll leaks**: Avoid fixed-width children that push past the viewport; check `320px` width.
- **Don't mask overflow with `overflow: hidden` blindly**: It clips focus rings, dropdowns, and sticky children.
- **No hover-only interactions**: Every action reachable on hover must also work via tap and keyboard.
- **Keep sticky headers compact**: Sticky navs on mobile should not steal vertical screen space or cover focused inputs when the mobile keyboard opens (use `scroll-margin-top`).

---

## Depth and Shadows

Shadows create depth and separate layers. Use them intentionally:

### Shadow Elevation System

Build a scale of shadows for different elevations:
- **sm**: Subtle, for cards and slight lifts
- **md**: Default, for dropdowns and popovers
- **lg**: Prominent, for modals and dialogs
- **xl**: Dramatic, rarely needed

### Natural Shadow Direction

Light comes from above. Shadows should:
- Fall downward (positive Y offset)
- Be slightly diffused (blur radius)
- Use semi-transparent black, not gray

```css
/* Natural shadow */
box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1);

/* Unnatural (shadow going up) - avoid */
box-shadow: 0 -4px 6px rgb(0 0 0 / 0.1);
```

### Combining Shadows

Layered shadows look more realistic:

```css
/* Two shadows: soft ambient + sharper direct */
box-shadow:
  0 1px 3px rgb(0 0 0 / 0.1),
  0 10px 20px rgb(0 0 0 / 0.05);
```

*Note: If your design system avoids shadows, use borders or background color differences to create separation.*

---

## Images and Icons

### Icon Sizing

Icons should feel balanced with adjacent text:
- For inline icons: slightly smaller than text line-height
- For standalone icons: size proportional to touch target

```html
<!-- Icon sized relative to text -->
<button class="flex items-center gap-2">
  <svg class="w-5 h-5">...</svg>
  <span class="text-base">Save</span>
</button>
```

### Icon Stroke Width

Thinner strokes feel more refined, thicker strokes feel friendlier:
- **1.5-2px**: Modern, elegant
- **2-2.5px**: Balanced, versatile
- **3px+**: Bold, playful

Match stroke weight to your typography weight.

---

## Empty States

Don't leave empty states blank. They're an opportunity:
- Explain what will appear here
- Guide the user to take action
- Use illustrations or icons to soften the emptiness

```html
<div class="text-center py-12">
  <svg class="mx-auto h-12 w-12 text-gray-400">...</svg>
  <h3 class="mt-2 text-sm font-medium text-gray-900">No projects</h3>
  <p class="mt-1 text-sm text-gray-500">Get started by creating a new project.</p>
  <button class="mt-4">Create Project</button>
</div>
```

---

## Form Design Patterns

Forms are where users do work. Make them effortless:

### Input Styling

```css
/* Well-designed input */
.input {
  @apply w-full px-3 py-2
         text-gray-900 placeholder-gray-400
         bg-white border border-gray-300 rounded-lg
         focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent
         transition-shadow duration-150;
}
```

### Label Placement

- **Above the input** (not inline) for most forms—clearer scanning
- **Floating labels** only if space is extremely tight
- **Required indicators**: Use `*` after the label, not before

### Error States

- Change border to `border-red-500`
- Add error icon inside input (right side)
- Show error message below input in `text-red-600 text-sm`
- Don't just rely on color—add an icon or text

### Field Grouping

```html
<!-- Group related fields visually -->
<fieldset class="space-y-4">
  <legend class="text-sm font-medium text-gray-700">Billing Address</legend>
  <!-- address fields with tighter spacing -->
</fieldset>

<!-- Separate groups with more space -->
<fieldset class="space-y-4 mt-8">
  <legend class="text-sm font-medium text-gray-700">Payment Method</legend>
  <!-- payment fields -->
</fieldset>
```

### Button Placement

- Primary action on the **right** (or bottom-right for forms)
- Secondary/cancel action on the **left** with less visual weight
- Destructive actions should require confirmation

---

## Accessibility Beyond Contrast

Accessibility is design quality, not a checkbox:

### Focus States

**Every interactive element needs a visible focus state.** Don't remove outlines without replacing them:

```css
/* Bad - removes accessibility */
:focus { outline: none; }

/* Good - replaces with visible ring */
:focus {
  outline: none;
  ring: 2px;
  ring-color: blue-500;
  ring-offset: 2px;
}

/* Tailwind shorthand */
.btn { @apply focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2; }
```

### Motion Sensitivity

Respect `prefers-reduced-motion`:

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

### Interactive Element Sizing

- **Minimum touch target**: 44x44px (48x48px preferred)
- **Adequate spacing** between clickable elements (at least 8px gap)
- **Large enough text** in buttons—minimum 14px

### Semantic HTML & Focus Management

- Use `<button>` for actions, `<a>` for navigation
- Use heading hierarchy (`h1` → `h2` → `h3`), don't skip levels
- Use `<nav>`, `<main>`, `<aside>`, `<footer>` landmarks
- Add `aria-label` when visual context isn't enough
- **Modal/drawer focus**: Trap focus inside open modals, close on `Escape`, and return focus to the trigger element on close
- **ARIA live regions**: Use `aria-live="polite"` for status/toast updates and `aria-live="assertive"` for urgent errors
- **Complete UI states & functional controls**: Every interactive surface must handle default, hover, focus-visible, active, disabled, loading (skeleton/spinner without layout shift), error (actionable retry), and empty states. Never ship dead navigation links or non-functional buttons.

---

## Subtle Animation & Transitions

Motion should feel natural, not distracting:

### Timing Principles

- **Micro-interactions**: 100-200ms (hover, focus, toggle)
- **Small transitions**: 200-300ms (dropdowns, tooltips)
- **Larger transitions**: 300-500ms (modals, page transitions)
- **Never exceed 500ms** for UI—it feels sluggish

### Easing Functions

```css
/* Enter: start fast, end slow (ease-out) */
.dropdown-enter { transition: all 200ms ease-out; }

/* Exit: start slow, end fast (ease-in) */
.dropdown-exit { transition: all 150ms ease-in; }

/* UI interactions: smooth (ease-in-out) */
.btn { transition: all 150ms ease-in-out; }
```

### What to Animate

**Do animate:**
- Background color on hover
- Transform (scale, translate) for emphasis
- Opacity for appear/disappear
- Box-shadow for elevation changes

**Don't animate:**
- Width/height (causes layout shift—use transform: scale instead)
- Anything that triggers layout recalculation
- Too many things at once

### Hover Feedback

```css
/* Subtle but noticeable */
.card {
  @apply transition-all duration-150 ease-in-out
         hover:shadow-md hover:-translate-y-0.5;
}

.btn {
  @apply transition-colors duration-150
         hover:bg-blue-600;
}
```
