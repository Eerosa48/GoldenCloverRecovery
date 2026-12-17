# Roadmap

| Phase | Focus | Exit gate |
|---|---|---|
| 0 | Initialization | Verified local workspace and branches, baseline preservation, shared docs, Codex configuration, collaboration test and initial reviewed commit |
| 1 | Website/business audit | Asset/content inventory, existing business workflows, subscriptions, provider capabilities, data and privacy needs |
| 2 | Architecture/configuration | Validate Astro/Cloudflare setup, Square/MassageBook boundaries, data/auth decision, costs and environments; approve migration plan outline |
| 3 | Branding/UI/UX | Compare the three [brand evolution options](DESIGN_SYSTEM.md) against the existing site and owner-held references. Obtain business-owner approval for the visual design, navigation, tokens and representative layouts. |
| 4 | Core redevelopment | Responsive accessible modular site; content and legacy URL handling validated |
| 5 | Booking/communications | Reliable booking integration, communication policies and provider capabilities validated |
| 6 | E-commerce | Sandbox product/cart/checkout/gift card flows, payment security and failure paths verified |
| 7 | Management/automation | Appropriate customer, inventory, analytics and automation workflows verified |
| 8 | Admin dashboard | Secure, business-owner-friendly routine management; permissions and usability verified |
| 9 | Security/backups/QA | Applicable compliance review, backup restore exercise, deployment checks, manual device and critical-flow tests |
| 10 | Production release | Owner-approved release/rollback plan; safe hosting/DNS transition; verify live site |
| 11 | Maintenance | Documented maintenance, monitoring, backup checks and prioritized future improvements |

Security and QA occur throughout. An earlier informational-site release is possible with explicit approval and a complete release gate for that scope. Do not implement later-phase capabilities merely because listed. `PROJECT_STATUS.md` tracks actual progress.

## Phase 1 audit sequence

Steps 1.1–1.4 cover the website, assets, content and business workflows. See [project status](PROJECT_STATUS.md) for results and authorization boundaries.

- **1.5 — Existing systems, subscriptions and cost baseline.** Record current tools, plan and expense categories, existing workflows and open questions in [business operations](BUSINESS_OPERATIONS.md). Apply the [free-first spending policy](PROJECT_OVERVIEW.md). Keep billing details private.
- **1.6 — MassageBook integration investigation.** After authorization, compare the current booking path with documented integration options available to the Practice plan. Identify limitations, added costs, privacy implications and a fallback that preserves booking continuity. Record what still needs account confirmation. Provider selection and implementation require separate decisions.
- **1.7 — Square integration investigation.** Compare [payment, digital storefront and management options](SQUARE_INTEGRATION.md), including service eligibility, costs, privacy and [MassageBook interoperability](MASSAGEBOOK_INTEGRATION.md#square-interoperability-supplement). Retain MassageBook as the booking authority. Treat Square Appointments as a future comparison only.
- **1.8 — Additional business capabilities.** Assess [six remaining areas](ADDITIONAL_CAPABILITIES.md) against current tools, costs, security, upkeep and possible phases. Include optional prepayment, external gift sales and the limits of emergency controls. Keep hosted checkout and the Web Payments SDK under consideration. Account access and implementation decisions remain open.
- **1.9 — Data, security and privacy.** Reconcile [reported operations and public offers](MASSAGEBOOK_INTEGRATION.md#owner-verification-checklist). Map [data flows, responsibilities, risks and recovery](DATA_SECURITY_PRIVACY.md) and distinguish the informational release from later booking, commerce, identity and administration controls. Research complete. Independent review pending.

Phase 1 remains open. The assessment identifies verification and professional review needs. It does not close D14–D18 or authorize Step 1.10, provider changes or implementation.
