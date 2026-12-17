# Design system

**Approved direction · 2026-12-15 · [D20](DECISIONS.md).** Golden Clover Recovery 2.0 should feel like a recognizable evolution of the original website. The business owner wants to keep the primary colors or close variations. The project owner welcomes thoughtful modernization within that constraint. **No final palette, visual design, typography or layout has been approved.**

## References for Phase 3

The project owner has collected a complete set of production website screenshots. During the design phase, consult those references alongside the [asset inventory](ASSET_INVENTORY.md) and [website audit](WEBSITE_AUDIT.md). Get the references from the owner when needed and keep the archive outside the public repository. Do not assume a local copy is available.

Keep the palette recognizable through gold, periwinkle or indigo hues and warm neutrals. Retain relevant branding such as the clover and authentic business imagery where rights, consent and quality permit. Verify webfont permissions before reuse. Aim for a calm, professional presentation with clear paths to services, contact and booking.

## Three directions to explore

Compare these options during [Phase 3](ROADMAP.md) using the same content and representative tasks. All three remain exploratory.

| Direction | What to explore |
|---|---|
| Faithful Evolution | Stay closest to the original palette, branding and presentation. Modernize layout, spacing, navigation and usability. |
| Refined Evolution | Develop richer relationships between the existing colors and complementary shades. Refine typography, layered surfaces and visual hierarchy. |
| Contemporary Evolution | Explore larger changes to composition, type and interaction while retaining recognizable color relationships, branding and imagery. |

## Design handoff

**Step 2.1 proposal for owner review.** Agree on [page responsibilities](ARCHITECTURE.md#routes-and-booking), [shared components](ARCHITECTURE.md#component-responsibilities) and representative content before requesting Phase 3 authorization. Use the same approved or synthetic examples across the three directions. Keep provider displays simulated and owner-held references private.

| Representative page | Customer task | Variations to compare |
|---|---|---|
| Home | Recognize the business, find a category and reach booking | Introduction with and without imagery, four category summaries, notice and reviews present or absent |
| Services | Compare offerings and follow a named anchor to a booking action | Long titles, eligibility and location text, price and duration hidden separately, contact fallback |
| Contact | Find hours and reach the business without a map | Long contact text, visible or withheld location, directions alone, map allowed or unavailable |

Use About to check narrative text and image treatment and Credits to check attribution links. Reuse the header, mobile navigation, footer and action states throughout. Start with all optional features off. Repeat with one enabled, then shared dependencies, loading, failure and maintenance. Compare wrapping, focus and reading order at narrow and large widths, with enlarged text, reduced motion, keyboard and screen readers. Include Windows and both orientations on iPhone and iPad. Keep the [audited constraints](ARCHITECTURE.md#presentation-and-performance) fixed while varying tokens and composition.

## How to compare the options

- **Recognition and consistency.** Carry the same visual language through public pages, booking, storefront, checkout and customer account screens where those features are approved and provider controls allow. Give the administrative dashboard a complementary appearance focused on readable information and efficient tasks. These examples add no release commitments.
- **Color and depth.** Explore restrained gradients, smooth color transitions, layered surfaces and subtle shadows. Keep text and controls legible across each background. The existing gold booking text on indigo measured 2.59 to 1 in the audit. Compare changes to shades and text colors against the WCAG 2.2 AA target.
- **Type and layout.** Compare modern typography, spacing and hierarchy from mobile through tablet and desktop. Check wrapping, enlarged text, keyboard navigation, visible focus, meaningful alternative text and clear form labels. Include Windows desktop browsers and actual iPhones and iPads in validation.
- **Motion and performance.** Use purposeful animation and microinteractions to indicate changes such as focus or confirmation. Respect reduced motion. Keep essential content and navigation available if effects or scripts fail. Check loading and responsiveness on mobile before retaining an effect.
- **Optional features.** In Phase 3 compare the same page with all optional sections off, one on and representative combinations, including a failed embed or maintenance notice. Show how content reflows and where focus moves when an action disappears. Review navigation, spacing, hierarchy and task completion on Windows, iPhone and iPad against [R03.08](REQUIREMENTS.md#r0308-keep-layouts-complete-in-every-supported-state).

## Shared implementation conventions

Use centralized CSS design tokens for colors, typography, spacing, layout widths, breakpoints, borders, shadows and motion. Use reusable Astro components for shared layouts, navigation, footers, cards, buttons, forms, notices and their states. Avoid unnecessary templates, frameworks and tracking.

The business owner approves the final direction, content, asset selections, palette, type, navigation, sitemap and representative responsive layouts. Record chosen token values, component states and accessibility checks here after design review.
