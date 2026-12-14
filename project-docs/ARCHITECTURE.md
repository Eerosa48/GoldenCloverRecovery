# Architecture

Status: approved direction; implementation details pending audit and validation.

## Current baseline
GitHub Pages publishes `main:/docs` at goldencloverrecovery.com. Existing HTML/CSS/assets and CNAME remain untouched while the new site is developed. Baseline commit: `fa105eaf6124a3e15d1ec4868d0322f808723562` (owner's Git verification, 2026-12-14).

## Target
Astro static-first public site using custom HTML/CSS/TypeScript. Cloudflare hosting target (Pages or Workers deployment details to be validated). Server-side functions only for necessary integrations, privileged admin actions, payment verification and webhooks. Prefer ordinary HTTP interfaces and isolated provider adapters; no mandatory UI framework. Local development on Windows, protected staging preview, production custom domain. Keep environments and credentials separate. Never point staging at live write APIs by default.

## Source of truth
| Domain | Proposed authority |
|---|---|
| Source, documentation and initial public content | GitHub repository |
| Products, commercial inventory, orders, payments and gift card balances | Square, where supported |
| Bookings | MassageBook initially; any replacement requires an approved migration |
| Commercial customer records | Approved provider (Square where appropriate); validate privacy and health-data boundaries |
| App-specific settings/content/auth | Supabase only if justified; not a medical record store |
| Medical data | Appropriate approved healthcare system; excluded from custom website storage |

Do not duplicate provider records unnecessarily. Verify provider APIs, licensing, account permissions, supported export/restore, costs and health-data suitability. Square booking operations, gift cards, communication features and embedded payment options are candidates, not verified implementation commitments. Never create independent unsynchronized booking calendars.

## Intended repository layout (create as needed)
```
AGENTS.md
project-docs/        # Shared documentation; never a public build input
CHANGELOG.md
README.md            # Add with application setup
src/
  components/
  layouts/
  pages/
  content/
  config/
  integrations/
  styles/
  utilities/
public/              # Approved public images/fonts/branding only
functions/           # Candidate server-side integration location; adapter-dependent
scripts/
docs/                # Legacy production site, preserve until migration approved
```
Future admin authentication and authorization must be enforced server-side. Do not expose private files via public assets. Keep secrets outside repository and publish only intended build output. Add `.gitignore`, `.env.example` (placeholders only), lockfile and build instructions before application development. Final routes, data model, deployment adapter and backup mechanism remain pending.
