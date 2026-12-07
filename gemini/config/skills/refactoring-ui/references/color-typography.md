# Color, Typography, Spacing, Layout & Dark Mode

## Color Theory & Psychology

The Color section below covers *how* to build palettes with HSL and manage shades. This section covers *which* colors to choose and *why*.

### Color Wheel Fundamentals

Colors divide into warm and cool:

- **Warm side** (red, orange, yellow): These colors advance—they feel closer, more energetic, more urgent. Use them for elements that need attention.
- **Cool side** (blue, green, purple): These recede—they feel farther, calmer, more stable. Use them for backgrounds, containers, and trust signals.

This warm/cool dynamic is a fundamental tool. A dashboard with a cool blue background and warm orange alert badges creates natural visual hierarchy through color temperature alone.

### Color Harmony Schemes

How you combine colors determines the overall feel:

**Analogous** (adjacent hues on the wheel, e.g., blue + blue-green + green):
Cohesive and calm. Low internal contrast. Best for interfaces that should feel unified and serene—content apps, healthcare, meditation. Risk: can feel monotonous without a neutral or accent to break it up.

**Complementary** (opposite hues, e.g., blue + orange):
High energy and contrast. Best for elements that need to pop—CTAs against their background, marketing pages, attention-grabbing moments. Risk: can feel harsh if both colors are at full saturation. Mute one side.

**Split-complementary** (one hue + the two hues adjacent to its complement):
Vibrant but more balanced than straight complementary. Best for designs that need variety without chaos. Gives you a clear primary with two supporting accents.

**Triadic** (three equidistant hues, e.g., red + yellow + blue):
Vibrant and balanced. Best for playful, creative apps. Use with restraint—one dominant, two as accents at lower saturation. Full-strength triadic is overwhelming.

For most product interfaces, **analogous with one complementary accent** is the safest and most professional starting point.

### Color Psychology by Hue

Each hue carries associations. Use these as starting points, then adjust for your specific domain and audience:

**Blue**: Trust, stability, calm, professionalism. The most universally safe choice—which is also why it's overused. Finance, healthcare, enterprise, social media. If you reach for blue, make sure it's because it fits, not because it's default.

**Green**: Growth, health, money, nature, success. Fintech, wellness, sustainability, positive states. Pairs well with blue for trust + growth.

**Red**: Urgency, energy, passion, danger. Food and restaurant apps, entertainment, sale CTAs, error states. Use sparingly in interfaces—a little red goes far. As a primary color, it's intense; as an accent, it's powerful.

**Purple**: Luxury, creativity, mystery, spirituality. Beauty, premium products, creative tools. **Note: AI massively overuses purple/violet as a default.** Only reach for purple if the domain genuinely calls for it.

**Orange**: Warmth, enthusiasm, friendliness, affordability. Social apps, education, CTAs, construction/energy. Less aggressive than red, more energetic than yellow. Underused in product design.

**Yellow**: Optimism, attention, caution, warmth. Best as a highlight or accent—difficult as a primary color because of readability on white backgrounds. Works well for warnings, badges, and drawing focus.

**Neutrals** (grays, off-whites, near-blacks): Sophistication, content-first design. Photography portfolios, editorial sites, developer tools. Letting the content be the color is itself a design choice—and often the most elegant one.

### Cultural Context

Color associations vary by culture. Consider your audience:

- White: purity and cleanliness (Western) vs mourning (parts of East Asia)
- Red: danger and stopping (Western) vs luck and prosperity (Chinese, Indian)
- Green: nature and go (Western) vs Islam (Middle East)
- Yellow: happiness (Western) vs mourning (parts of Latin America)

For global products, lean on blues and greens (most universally positive) and test assumptions with your target audience.

### Saturation as a Design Lever

Saturation is the most underused tool for escaping generic AI design:

- **High saturation**: Energetic, playful, youthful, attention-grabbing. Use for consumer apps, children's products, marketing pages.
- **Low/muted saturation**: Sophisticated, calm, mature, professional. Use for enterprise, healthcare, finance, content-focused apps.
- **The muted palette trick**: Take any hue and reduce saturation by 20-40%. The result instantly looks more intentional and designed. Most AI-generated UIs use fully saturated colors—muting them is the single fastest way to escape the "AI look."
- **Mixed saturation strategy**: Muted base palette for backgrounds and containers, one saturated accent color for primary actions and key data. This creates focus without visual noise.

```css
/* AI default: fully saturated, feels generic */
--primary: hsl(250, 90%, 55%);

/* Muted: same hue, instantly more sophisticated */
--primary: hsl(250, 45%, 50%);

/* Even more restrained: works for enterprise/formal */
--primary: hsl(250, 30%, 45%);
```

### The Palette Decision Tree

1. **Determine personality** (from `references/design-thinking.md`) → this sets your saturation range
2. **Pick dominant hue** based on color psychology and what your domain needs to communicate
3. **Choose harmony scheme** based on how much variety you need (analogous for calm, split-complementary for energy)
4. **Set saturation** to match personality (formal/reserved = muted, casual/expressive = vivid)
5. **Build the full palette** using the HSL shade-building mechanics in the Color section below

---

## Visual Hierarchy

Hierarchy is the foundation of good UI. Users should immediately understand what's important.

### The Hierarchy Toolkit

You have three primary tools to establish hierarchy:

1. **Size** — Larger elements draw more attention
2. **Weight** — Bolder text feels more important
3. **Color** — Higher contrast elements stand out

The key insight: **don't rely on size alone**. A common mistake is making primary content huge and secondary content tiny. Instead, use all three tools together.

### De-emphasize by Reducing Contrast

Instead of making important things bigger, try making unimportant things less prominent:
- Use lighter colors for secondary text (not smaller sizes)
- Reduce font weight for supporting information
- Use muted colors for metadata (dates, labels, counts)

### Semantic Color vs Visual Hierarchy

Don't let semantics override hierarchy. A "danger" action that's rarely used shouldn't be bright red if it competes with the primary action. Use muted reds for destructive secondary actions.

```css
/* Primary destructive action - prominent */
.btn-danger-primary { @apply bg-red-600 text-white; }

/* Secondary destructive action - muted */
.btn-danger-secondary { @apply text-red-600/70 bg-transparent; }
```

### Labels and Data

When showing label-value pairs, the data is usually more important than the label:
- De-emphasize labels (lighter color, smaller size, or all caps with letter-spacing)
- Let the values stand out naturally

```html
<!-- Labels de-emphasized, values prominent -->
<div>
  <span class="text-xs uppercase tracking-wide text-gray-500">Status</span>
  <span class="text-gray-900 font-medium">Active</span>
</div>
```

---

## Typography

### Font Size Scale

Use a modular scale with intentional jumps. Avoid arbitrary sizes.

Recommended scale (based on a ~1.25 ratio):
- **xs**: 12px — Fine print, captions
- **sm**: 14px — Secondary text, metadata
- **base**: 16px — Body text (minimum for readability)
- **lg**: 18px — Emphasized body, lead paragraphs
- **xl**: 20px — Subheadings
- **2xl**: 24px — Section headings
- **3xl**: 30px — Page headings
- **4xl**: 36px — Hero text
- **5xl+**: 48px+ — Display text, marketing

### Line Height

Line height should decrease as font size increases:
- **Small text (12-14px)**: 1.5-1.75 (needs more breathing room)
- **Body text (16-18px)**: 1.5-1.65
- **Headings (24px+)**: 1.2-1.35 (tighter feels more refined)

### Letter Spacing

- **All-caps text**: Add 0.05-0.1em tracking (uppercase needs room)
- **Large headings**: Consider slight negative tracking (-0.02em)
- **Body text**: Leave default

### Font Weight Strategy

Avoid using too many weights. Pick 2-3:
- **Normal (400)**: Body text
- **Medium (500)**: Emphasis, UI elements
- **Semibold/Bold (600-700)**: Headings, strong emphasis

Using medium (500) for UI text often looks more refined than jumping straight to bold.

### Line Length

Optimal reading: **45-75 characters** per line. For a 16px font, that's roughly 20-35em or 320-560px.

```css
.prose { max-width: 65ch; } /* ch unit = width of '0' character */
```

---

## Color

### Building a Color Palette

Every color needs a full range of shades (typically 9-10):
- **50-100**: Backgrounds, subtle fills
- **200-300**: Borders, disabled states
- **400-500**: Icons, secondary text
- **600-700**: Primary text, buttons
- **800-900**: Headings, high-emphasis text

### Defining Colors with HSL

HSL (Hue, Saturation, Lightness) is more intuitive for building palettes:

```css
/* Base color */
--primary-600: hsl(220, 65%, 50%);

/* Lighter (increase lightness, slightly decrease saturation) */
--primary-100: hsl(220, 60%, 95%);

/* Darker (decrease lightness, can increase saturation slightly) */
--primary-800: hsl(220, 70%, 30%);
```

Key insight: **perceived brightness changes with hue**. Yellow appears brighter than blue at the same lightness. Adjust accordingly.

### Color for UI States

- **Hover**: Darken by one shade (500 → 600) or reduce lightness by 5-10%
- **Active/Pressed**: Darken another shade (600 → 700)
- **Disabled**: Reduce saturation significantly, increase lightness
- **Focus**: Use a ring/outline, don't change the element's color

### Grays Aren't Truly Gray

Add a hint of color to your grays for warmth or coolness:
- **Warm grays**: Add a touch of yellow/orange (better for friendly, approachable UIs)
- **Cool grays**: Add a touch of blue (better for professional, technical UIs)

```css
/* Cool gray (slight blue) */
--gray-600: hsl(215, 15%, 40%);

/* Warm gray (slight yellow) */
--gray-600: hsl(40, 10%, 40%);
```

### Accessible Color Contrast

- **Body text**: Minimum 4.5:1 contrast ratio (WCAG AA)
- **Large text (18px+ bold or 24px+)**: Minimum 3:1
- **UI components**: Minimum 3:1 against adjacent colors
- **Don't rely on color alone**: Use icons, text, or patterns alongside
- **Verify mathematically, never guess**: Light gray on slightly lighter gray ("grey-on-grey hallucination") often fails WCAG AA. Run `python3 scripts/contrast-check.py "<fg-hex>" "<bg-hex>"` to verify ratios.
- **Text over photos or gradients**: Always add a protective scrim/overlay (`bg-black/50` or linear gradient) behind text so contrast holds across the brightest pixels of the image.

### Don't Use Pure Black

Pure black (#000) feels harsh and unnatural. Use a very dark gray instead:

```css
/* Too harsh */
color: #000;

/* Better - dark but not absolute */
color: #1a1a1a; /* or hsl(0, 0%, 10%) */
```

---

## Spacing

### Spacing Scale

Use a consistent scale based on a base unit (typically 4px or 8px):

```
4, 8, 12, 16, 24, 32, 48, 64, 96, 128...
```

Avoid arbitrary values like 13px or 27px. Constraints create consistency.

### Spacing Relationships

- **Related items**: Closer together (8-12px)
- **Grouped but distinct**: Medium spacing (16-24px)
- **Separate sections**: Larger gaps (32-64px)

The principle: **proximity implies relationship**. Group related items tightly; separate unrelated items clearly.

### Start with Too Much Space

It's easier to remove whitespace than to add it later. Start generous, then tighten only where needed. Most designs are too cramped, not too airy.

### Padding Consistency

Buttons and inputs should have consistent internal proportions:
- Horizontal padding: 1.5-2x vertical padding
- Maintain aspect ratio across sizes

```css
/* Small */
.btn-sm { @apply px-3 py-1.5; }

/* Medium */
.btn-md { @apply px-4 py-2; }

/* Large */
.btn-lg { @apply px-6 py-3; }
```

---

## Layout

### Don't Fill the Whole Width

Content shouldn't span edge-to-edge on large screens. Use max-width constraints:

```css
.container {
  max-width: 1200px;
  margin-inline: auto;
  padding-inline: 1rem;
}
```

### Grids Aren't Always the Answer

Not everything needs a 12-column grid. Simple layouts often work better with:
- Max-width containers
- Flexbox for alignment
- Natural content flow

### Give Elements Room to Breathe

Tight layouts feel cheap. Add generous padding to:
- Cards and panels (24-32px minimum)
- Sections (48-96px vertical)
- Page margins (16-24px on mobile, more on desktop)

### Alignment

- **Left-align most text** (easier to scan)
- **Center short headings and CTAs** (draws focus)
- **Right-align numbers in tables** (decimal alignment)

---

## Dark Mode Design

Dark mode isn't just inverting colors. It requires a different approach:

### Reduce Contrast, Not Invert

- **Don't use pure white text** on dark backgrounds—it's too harsh. Use `gray-100` or `gray-200`
- **Don't use pure black backgrounds**—use `gray-900` or `gray-950` (e.g., `#0f172a`)
- **Reduce elevation shadows**—they're less visible on dark; use subtle borders or lighter backgrounds instead

### Color Adjustments

```css
/* Light mode */
--bg-primary: #ffffff;
--text-primary: #111827;    /* gray-900 */
--text-secondary: #6b7280;  /* gray-500 */

/* Dark mode - not just inverted */
--bg-primary: #0f172a;      /* slate-900 */
--text-primary: #f1f5f9;    /* slate-100 */
--text-secondary: #94a3b8;  /* slate-400 */
```

### Saturation Shifts

Colors appear more vibrant on dark backgrounds. **Reduce saturation** slightly for primary colors in dark mode to avoid overwhelming the user.

### Surface Hierarchy

Use lighter surfaces (not shadows) to indicate elevation:
- **Base**: `bg-gray-900`
- **Raised card**: `bg-gray-800`
- **Modal/dropdown**: `bg-gray-700`
