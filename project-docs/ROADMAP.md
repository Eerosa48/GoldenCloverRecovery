# Roadmap

| Phase | Focus | Exit gate |
|---|---|---|
| 0 | Initialization | Verified local workspace and branches, baseline preservation, shared docs, Codex configuration, collaboration test and initial reviewed commit |
| 1 | Website/business audit | Complete · Reviewed website, asset and content inventories, operations, costs, providers, privacy, recovery, requirements and acceptance criteria. Owner approved the findings and [initial development scope](REQUIREMENTS.md#release-scope) under D22. |
| 2 | Architecture/configuration | Validate the static-first Astro and Cloudflare direction, public content, provider boundaries, costs and environments. Identify any need for application data or identity before selecting services. Review [D21 control options](ARCHITECTURE.md#feature-controls), dependencies, safe defaults and restoration. Approve migration plan outline. |
| 3 | Branding/UI/UX | Compare the three [brand evolution options](DESIGN_SYSTEM.md) against the existing site and owner-held references. Obtain business-owner approval for the visual design, navigation, tokens and representative layouts. |
| 4 | Core redevelopment | Responsive accessible modular site; content and legacy URL handling validated |
| 5 | Booking/communications | Reliable booking integration, communication policies and provider capabilities validated |
| 6 | E-commerce | Sandbox product/cart/checkout/gift card flows, payment security and failure paths verified |
| 7 | Management/automation | Appropriate customer, inventory, analytics and automation workflows verified |
| 8 | Admin dashboard | Secure, business-owner-friendly routine management; permissions and usability verified |
| 9 | Security/backups/QA | Applicable compliance review, backup restore exercise, deployment checks, manual device and critical-flow tests |
| 10 | Production release | Owner-approved release/rollback plan; safe hosting/DNS transition; verify live site |
| 11 | Maintenance | Documented maintenance, monitoring, backup checks and prioritized future improvements |

Security and QA apply throughout. The informational site comes first. For an early informational release, include booking continuity, security, QA, rollback and maintenance checks from Phases 5 and 9–11. Production release requires separate approval. Later platform features require their own approval. See the [Phase 2 handoff](PROJECT_STATUS.md#phase-2-handoff).

## Phase 1 audit sequence

Steps 1.1–1.4 cover the website, assets, content and business workflows. See [project status](PROJECT_STATUS.md) for results and authorization boundaries.

- **1.5 — Existing systems, subscriptions and cost baseline.** Record current tools, plan and expense categories, existing workflows and open questions in [business operations](BUSINESS_OPERATIONS.md). Apply the [free-first spending policy](PROJECT_OVERVIEW.md). Keep billing details private.
- **1.6 — MassageBook integration investigation.** After authorization, compare the current booking path with documented integration options available to the Practice plan. Identify limitations, added costs, privacy implications and a fallback that preserves booking continuity. Record what still needs account confirmation. Provider selection and implementation require separate decisions.
- **1.7 — Square integration investigation.** Compare [payment, digital storefront and management options](SQUARE_INTEGRATION.md), including service eligibility, costs, privacy and [MassageBook interoperability](MASSAGEBOOK_INTEGRATION.md#square-interoperability-supplement). Retain MassageBook as the booking authority. Treat Square Appointments as a future comparison only.
- **1.8 — Additional business capabilities.** Assess [six remaining areas](ADDITIONAL_CAPABILITIES.md) against current tools, costs, security, upkeep and possible phases. Include optional prepayment, external gift sales and the limits of emergency controls. Keep hosted checkout and the Web Payments SDK under consideration. Account access and implementation decisions remain open.
- **1.9 — Data, security and privacy.** Reconcile [reported operations and public offers](MASSAGEBOOK_INTEGRATION.md#owner-verification-checklist). Map [data flows, responsibilities, risks and recovery](DATA_SECURITY_PRIVACY.md) and distinguish the informational release from later booking, commerce, identity and administration controls. The owner reported ChatGPT’s independent approval at `9e015b0`. Step 1.10 corrects the inventory of embedded services.
- **1.10 — Requirements and acceptance criteria.** Mapped [24 areas](REQUIREMENTS.md#coverage-map) to evidence, priorities, dependencies and proposed checks, including [independent feature management](REQUIREMENTS.md#independent-feature-management). The owner reported ChatGPT’s independent approval of `452af6a`.
- **1.11 — Final audit review and approval.** Complete. Reconciled guest checkout, conditional cart-to-gift conversion and emergency suspension during restoration. The owner approved the planning baseline and chose the informational site first under [D22](DECISIONS.md#phase-1-closure).

## Phase 2 — Architecture and configuration

The owner reported ChatGPT’s independent approval of Phase 1 closure at `20a124b` and authorized Step 2.1.

- **2.1 — Core website architecture.** [Proposal prepared for review](ARCHITECTURE.md). All 31 core items map to responsibilities, dependencies and verification. D14–D18 remain pending.
- **Earliest design review.** Once the owners agree on the [design handoff](DESIGN_SYSTEM.md#design-handoff), request separate authorization to compare the three Phase 3 directions. Visual exploration can precede application setup.
- **Remaining architecture review.** Resolve [decisions in order of need](ARCHITECTURE.md#decision-timing), including protected previews, hosting, cost and the migration and recovery outline. Further work requires owner authorization.
