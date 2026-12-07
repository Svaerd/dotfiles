# Design Thinking: Personality & Layout Strategy

## Design Personality & Tone

Every interface has a personality whether you choose one or not. Choosing intentionally is the difference between a design that feels right and one that feels generic.

### The Personality Spectrum

Plot your design on two axes:

- **Formal ↔ Casual**: How structured and serious vs relaxed and approachable
- **Reserved ↔ Expressive**: How restrained and minimal vs bold and vibrant

Four quadrants:

| | Reserved | Expressive |
|---|---|---|
| **Formal** | Banking, legal, enterprise, government | Luxury brands, high-end retail, fashion |
| **Casual** | Developer tools, documentation, utilities | Gaming, social apps, children's education |

### Mapping Design Signals to Personality

Each visual lever pushes the design toward a quadrant:

- **Border-radius**: 2-4px (formal) → 8-12px (moderate) → 16px+ (casual). Match to personality—don't default to max.
- **Font choice**: Geometric sans like Inter/Roboto (modern, neutral), humanist sans like Source Sans/Nunito (friendly, approachable), serif like Merriweather/Playfair (traditional, authoritative), monospace accents (technical, developer-oriented)
- **Color saturation**: Low/muted (reserved) → high/vibrant (expressive). See `references/color-typography.md`.
- **Whitespace density**: Generous (formal, premium) → tight (casual, energetic, data-dense)
- **Shadow style**: Subtle and diffused (reserved) → dramatic with strong offsets (expressive). Or no shadows at all for minimal/flat designs.
- **Imagery style**: Photography (authentic, serious) → illustration (approachable, playful) → icons only (utilitarian, technical)

### Domain Personality Anchors

Use these as starting points, not rigid rules. The specific product and audience always override.

**Fintech / Banking**: Formal + reserved. Muted blues and greens, small border-radius (4-6px), geometric sans-serif, dense data layouts, minimal decoration. Trust is communicated through restraint.

**Healthcare / Medical**: Formal + reserved. Calming blues, greens, or teals. Generous whitespace, clear section breaks, large touch targets. Accessibility is non-negotiable. Avoid anything that feels playful—patients want confidence.

**E-commerce**: Varies by market segment. Budget/mass-market = casual + expressive (bright colors, large CTAs, energy). Luxury = formal + expressive (muted palette, serif headings, dramatic whitespace, restrained CTAs).

**Creative Tools**: Casual + expressive. Bold accent colors against neutral backgrounds. Asymmetric layouts, personality in empty states and onboarding. The tool should feel inspiring, not corporate.

**Education**: K-12 = casual + expressive (warm colors, rounded shapes, friendly type, illustrations). Professional/adult learning = casual + reserved (clean, focused, minimal distraction from content).

**SaaS Dashboards**: Casual + reserved. Neutral base palette with functional color for data and states. Dense but organized. The interface should disappear—users are here for the data, not the design.

**Media / Content**: News = formal + reserved (classic typography, structured grids, minimal color). Entertainment = casual + expressive (bold imagery, vivid color, immersive layouts).

**Developer Tools**: Casual + reserved. Monospace accents, dark mode preference, minimal decoration. High information density done well. Let the content breathe but don't waste space on decoration.

### The "Who Is This For?" Checklist

Before making any visual choices, answer these:

1. **Who is the primary user?** (Age, technical literacy, context of use)
2. **What emotional response should this evoke?** (Trust, excitement, calm, urgency)
3. **What builds trust in this domain?** (Restraint? Polish? Friendliness? Data density?)
4. **What do competitors look like?** (And how should this differentiate without being alien?)
5. **Which personality quadrant does this land in?**

---

## Layout Decision Framework

Layout should be driven by content and user goals, not by template defaults.

### Content-First Layout Selection

Start by identifying the primary content type, then match the layout pattern:

**Long-form text** (articles, documentation, policies):
Narrow single column, 65ch max-width. Minimal sidebar distractions. Reading is linear—the layout should be too.

**Data comparison** (analytics, pricing, feature comparison):
Multi-column tables or side-by-side panels. Users need to scan horizontally. Dense but aligned.

**Status monitoring** (dashboards, ops consoles, admin overviews):
Dense card grids with visual indicators (color, icons, sparklines). Information density is a feature. Prioritize scanability over aesthetics.

**Media browsing** (galleries, portfolios, product catalogs):
Masonry or uniform grid. Let the content be the design. Minimal chrome, maximum visual real estate.

**Sequential workflow** (onboarding, checkout, multi-step forms):
Stepped/wizard layout. One task per screen. Progress indicator. Remove distractions—hide the main nav if needed.

**Exploration / discovery** (social feeds, marketplaces, content discovery):
Asymmetric layouts, varied card sizes, visual hooks. The layout should invite browsing. Infinite scroll or paginated based on content depth.

### Information Density Spectrum

How much to show at once depends on who's using it and what they need:

**Sparse** (marketing sites, onboarding flows):
Large type (18-24px body), generous whitespace (48-96px between sections), few elements per screen. Every element is a deliberate choice. Padding is a feature.

**Moderate** (most product interfaces):
Standard type (16px body), balanced spacing (24-48px between sections), clear grouping. The workhorse density for most apps.

**Dense** (dashboards, admin panels, developer tools, financial terminals):
Compact type (13-14px body), tighter spacing (12-24px between sections), more elements visible at once. Users are experts—they want data, not whitespace. Still needs clear hierarchy and grouping.

Each density level implies different defaults for your spacing scale, font sizes, component padding, and border-radius.

### Navigation Pattern Selection

Choose based on your app's structure:

- **Top horizontal nav**: Best for marketing sites and apps with fewer than 5 top-level sections. Clean, familiar, leaves vertical space open.
- **Sidebar nav**: Best for apps with 5+ sections, complex hierarchies, or where users switch contexts often. Persistent and scannable.
- **Tab bar**: Best for distinct content views within a section. Keep to 2-5 tabs.
- **Bottom nav (mobile)**: Best for mobile-primary apps with 3-5 core destinations. Thumb-friendly.
- **Hybrid** (top nav + sidebar): Best for documentation sites, complex SaaS. Section navigation up top, page tree in sidebar.

### Domain Layout Profiles

Concrete starting points that reinforce the personality anchors:

**Fintech dashboard**: Sidebar nav with icon + label. Main area: stat cards across the top row, data table or chart below. Dense grid. Muted palette with color reserved for data visualization and status indicators.

**Creative portfolio**: Full-bleed hero image. Asymmetric project grid below. Minimal nav (logo + hamburger, or a few text links). Generous whitespace between projects. Let the work speak.

**Healthcare portal**: Centered layout, max-width ~720px. Clear section headings. Generous padding on form groups. Step-by-step flows for complex tasks. Obvious "next" actions. No dense data on patient-facing screens.

**E-commerce storefront**: Product grid with filters sidebar (collapsible on mobile). Sticky header with cart. Prominent "Add to Cart" CTAs. Quick-view modals for product details. Visual hierarchy: image → price → name → reviews.

**Developer documentation**: Fixed sidebar with collapsible page tree. Narrow content column (~65ch). Code blocks with syntax highlighting and copy button. "On this page" section for long docs. Version selector in top nav.

**Social / community app**: Single-column feed, max-width ~600px. Floating compose button. Inline interactions (like, reply) without page transitions. Infinite scroll. Minimal nav—the feed is the experience.

**Admin panel**: Sidebar nav with grouped sections. Data tables with sort, filter, bulk select. Settings as grouped form sections, not individual pages. Breadcrumbs for deep hierarchies.

**Content / media app**: Wide content area for articles or video. Minimal chrome during consumption. Related content below or in a minimal sidebar. Reading/viewing mode that strips away UI.

### Breaking the Single-Page-App Trap

Not everything belongs on one screen:

- **Multi-step processes**: Use wizard flows. Don't make the user see steps they haven't reached.
- **Infrequent settings**: Separate page or dedicated panel. Don't clutter the main view with rarely-used controls.
- **Complex detail views**: Dedicated page, not inline expansion, when the detail has its own depth (sub-items, related content, actions).
- **Rule of thumb**: If you're scrolling more than 3 viewport heights, the page is doing too much. Consider splitting.
