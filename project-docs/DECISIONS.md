# Decision log

Initial record, 2026-12-14. Approved decisions reflect the owners' conversation; pending details require explicit validation/approval.

| ID | Status | Decision / rationale |
|---|---|---|
| D01 | Approved | Use ChatGPT + Codex with repository documentation as the collaboration bridge; no required separate Work workflow. |
| D02 | Approved | Keep `main` and permanent `develop` only; owner approves production releases. |
| D03 | Approved | Retain useful existing assets/content; clean modular redevelopment rather than patching legacy pages. |
| D04 | Approved | Astro, custom HTML/CSS/TypeScript and design tokens; reusable layouts/components without unnecessary UI frameworks. |
| D05 | Approved | Cloudflare hosting target, free-first, portable architecture; precise deployment configuration remains pending. |
| D06 | Approved | Square-backed payments/commerce preferred; branded checkout, no custom card processor. |
| D07 | Approved | Retain MassageBook initially; investigate unified booking and alternatives without disruption or duplicate calendars. |
| D08 | Approved | Manual testing on desktop and iPhones/iPads plus build/type checks; defer Playwright, Vitest, Lighthouse. |
| D09 | Approved | Plan simple owner-facing admin dashboard; use existing provider dashboards until needed. |
| D10 | Approved | Target $0 additional fixed monthly website infrastructure; fees and necessary paid services require approval. |
| D11 | Approved | Exclude AI chatbots and custom medical records; other AI/accounting capabilities future/low priority. |
| D12 | Approved | Use `project-docs/` because legacy `docs/` is the live publishing directory. Keep legacy source untouched until approved migration. |
| D13 | Approved | Preferred Codex model GPT-6.3 Astra, subject to actual availability; Extra High for audit/architecture/security, High for major implementation, higher effort for final review as available. Lighter available models for routine work. No need to maximize effort on every task. |
| D14 | Pending | Supabase only if necessary for application data/auth; validate security, availability, cost and independent backups. |
| D15 | Pending | Repository privacy after safe hosting migration; currently public. |
| D16 | Pending | Healthcare/privacy applicability, provider contracts, communication and commerce obligations; validate before relevant feature launches. |
| D17 | Pending | Final backup schedule, off-site destination, recovery targets and supported provider exports. |
| D18 | Pending | Final Square APIs, booking provider, communications, admin authentication, catalog and hosting configuration based on audit. |

## 2026-12-15 — Owner-approved direction

| ID | Status | Decision and trade-offs |
|---|---|---|
| D19 | Approved | Extend D10's free-first approach across development and operations. Avoid new recurring costs during initial development unless essential business, security, privacy or reliability needs justify them. The [paid service review](PROJECT_OVERVIEW.md) compares costs, limits, free alternatives and exit options. A justified need still requires explicit owner approval before spending. |
| D20 | Approved | Evolve the existing brand under D03 and D04. Preserve recognition through the original primary colors or close variations while allowing changes for readability, accessibility and usability. Compare the three [exploratory directions](DESIGN_SYSTEM.md) in Phase 3. The final palette, typography, assets and layouts remain undecided. |

## 2026-12-17 — Independent feature management

| ID | Status | Decision and trade-offs |
|---|---|---|
| D21 | Approved | The owner requires independent control of optional features throughout the website’s lifecycle under [R03](REQUIREMENTS.md#independent-feature-management). Develop, preview, enable, disable, maintain and restore each feature without unnecessary disruption to unrelated functions. Respect dependencies, existing obligations and mandatory safeguards. This supports incremental releases and limits the impact of failures. More controls add testing and upkeep, so prefer the simplest sufficient mechanism under D04 and D19. [Phase 2 evaluation](ARCHITECTURE.md#feature-controls) will determine the implementation. |

## Phase 1 closure

| ID | Status | Decision and trade-offs |
|---|---|---|
| D22 | Approved | On 2026-12-17 the owner approved the reconciled Phase 1 findings as the planning baseline and the [informational website](REQUIREMENTS.md#release-scope) as the initial development scope. Preserve the attributed MassageBook handoff and D21 controls. This lets public design and content proceed independently of future commerce, accounts and administration. Proposed acceptance cases still need validation. D14–D18 remain pending. Phase 2 work, implementation, final design, spending, provider changes and production release require separate authorization. |

Append new decisions with date, status, rationale, trade-offs and owner approval. Do not rewrite history to make unapproved proposals appear approved.
