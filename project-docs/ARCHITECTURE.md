# Architecture

The owner approved the informational site as the [initial development scope](DECISIONS.md#phase-1-closure). Detailed architecture and implementation choices remain open.

## Current baseline
GitHub Pages publishes `main:/docs` at goldencloverrecovery.com. Existing HTML/CSS/assets and CNAME remain untouched while the new site is developed. Baseline commit: `fa105eaf6124a3e15d1ec4868d0322f808723562` (owner's Git verification, 2026-12-14).

## Target
Astro static-first public site using custom HTML/CSS/TypeScript. Cloudflare hosting target (Pages or Workers deployment details to be validated). Server-side functions only for necessary integrations, privileged admin actions, payment verification and webhooks. Prefer ordinary HTTP interfaces and isolated provider adapters; no mandatory UI framework. Local development on Windows, protected staging preview, production custom domain. Keep environments and credentials separate. Never point staging at live write APIs by default.

## Feature controls

**Approved boundary.** [D21](DECISIONS.md#2026-12-17--independent-feature-management) requires independently configurable optional features. Apply it to public pages, components, content sections, services, integrations, administrative tools and future capabilities. Keep a reusable module’s inputs, dependencies, outputs and fallback explicit so it can be changed or replaced without editing unrelated features. See [R03 and the proposed cases](REQUIREMENTS.md#independent-feature-management).

**Phase 2 evaluation.** Prefer one authoritative definition of each setting per environment. Identify the responsible owner, safe default, prerequisites, affected routes and jobs, and reversal procedure. A small set of reviewed native settings may suffice. Use a feature flag where a choice needs to vary. Avoid separate switches for internal details that always change together. No commercial flag service, new framework, database, subscription or external management platform is assumed. Evaluate additions under [D10 and D19](PROJECT_OVERVIEW.md#free-first-development-and-operations).

| Control | Appropriate use to evaluate | Limit and verification |
|---|---|---|
| Build time | Omit optional static routes, sections, assets and discovery entries from generated output. | A change requires a new build and approved release. Inspect the output and retire obsolete copies. |
| Deployment time | Select a reviewed artifact and environment settings for a protected preview or production. | Check the effective settings and destination before promotion. A deployment setting alone cannot remove content already built into public files. |
| Runtime | Recheck availability where requests or jobs execute if changes must take effect between releases. | Validate dependencies and state before accepting work and again before dispatch. Require server-side authorization for protected operations. Account for stale state, outages, cost and recovery. |
| Emergency suspension | Stop a feature or public activity across routes, workers and caches. Preserve a separately protected recovery path. | Override ordinary enablement, including during rollback. Rehearse the time to take effect. A manual replacement may suffice for static pages only if it meets the approved response need. |
| Provider control | Check external booking, directories, checkout links, subscriptions, reminders and outstanding benefits with each authority. | A local switch cannot stop an independent provider. Record each route as stopped, still active or unverified and assign follow-up. |

**Candidate states.** Start with **Disabled** (no new use) and **Enabled** (permitted use after all checks). Consider **Preview only** for authorized reviewers in isolation and **Maintenance** for a temporary pause with an approved notice or support route. These are proposals. A protected preview can use different settings without adding a third production state.

Resolve dependencies before activation. For example, gift sales need eligible payment and issuance paths, while support for an existing certificate must survive a sales pause. A map failure need not affect separately approved location text or booking. Reject cycles and conflicting settings. Reject an invalid build or deployment without replacing the working release. When current authority or safety cannot be established, block affected new activity and preserve safe unrelated work.

Keep a restricted history of actor, time, scope, reason, previous and requested state, outcome and revision. Restore a reviewed change selectively against current permissions, content rights and dependencies. Never undo a suspension or replay a queue merely by restoring a revision. A future [owner workspace](REQUIREMENTS.md#r11-owner-workspace) could show effective state, consequences, provider exceptions and a confirmation before an authorized change. Keep configuration authority separate from production release authority.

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
