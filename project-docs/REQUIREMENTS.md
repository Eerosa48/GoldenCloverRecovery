# Requirements

Phase 1 · Step 1.11 · 2026-12-17 · **Approved planning baseline** · [Feature controls](#independent-feature-management) · [Scope](#release-scope) · [Coverage](#coverage-map) · [Verification](#verification) · [Open choices](#decisions-and-dependencies)

The [project goals](PROJECT_OVERVIEW.md) are a cohesive customer experience, straightforward business administration and affordable upkeep. The [decision log](DECISIONS.md) governs conflicts. R01–R14 below retain their approved wording and priority. D21 requires independent feature management under R03. [D22](DECISIONS.md#phase-1-closure) records the approved audit baseline and initial scope. Detailed cases and later phase assignments remain proposals. This approval grants no implementation or deployment authority.

## Approved requirements

| ID | Priority | Requirement |
|---|---|---|
| R01 | Critical | Rebuild a polished, responsive, accessible public site with accurate service information and clear navigation. Preserve the recognizable brand and original primary colors or close variations under the [approved design direction](DESIGN_SYSTEM.md). |
| R02 | Critical | Reuse approved existing assets and content; verify licenses, accuracy and suitability before publishing. |
| R03 | Critical | Use reusable Astro components and centralized CSS design tokens. Centralize shared layouts, business configuration and service content to avoid repeated markup and unnecessary dependencies. |
| R04 | Critical | Maintain functional MassageBook booking during redevelopment and at initial release; preserve booking continuity. |
| R05 | Critical | Provide a branded, secure Square-backed checkout where appropriate, with authoritative server-side order/payment validation and no raw card handling. |
| R06 | Critical | Implement appropriate privacy, security, fraud prevention, backup/restore and safe deployment controls. |
| R07 | High | Provide a storefront, product discovery, cart/checkout, purchase confirmation and digital gift cards as supported by Square. |
| R08 | High | Improve customer communications, booking reminders and contact experience without unnecessary data collection. Prioritize retaining the established number and business identity where feasible. Verify SMS automation and synchronization support before relying on either. |
| R09 | High | Provide appropriate customer management, inventory, business analytics and workflow automation; prefer existing provider capabilities. |
| R10 | High | Implement free-first SEO: metadata, canonical URLs, sitemap, accessible semantic markup, local business information and Search Console where appropriate. Preserve existing URL value with redirects when needed. |
| R11 | High | Plan a secure, simple admin interface for routine content, prices/services, hours, announcements and supported commerce/booking operations. Use provider dashboards until integration is justified. |
| R12 | Long-term | Evaluate unified/native booking and possible MassageBook replacement; prove availability, synchronization, permissions, migration, costs and fit before switching. One authoritative booking calendar. |
| R13 | Future | Evaluate customer self-service, accounting integration and optional AI accounting/agents only if justified. |
| R14 | Excluded | AI chatbots and custom medical record systems. |

## Evidence and limits

- **Verified source.** The [technical audit](WEBSITE_AUDIT.md) and Step 1.10 source review identify five pages, four service anchors, twelve links to one [MassageBook destination](MASSAGEBOOK_INTEGRATION.md#current-integration-baseline), a Home reviews frame, a Contact Google Map and separate directions links. The audit found obstructed anchors, layout overflow, missing alternatives, low contrast and content hidden without scripts. Recheck all of these on a replacement.
- **Owner-reported operations.** The [business baseline](BUSINESS_OPERATIONS.md) covers four active categories, mobile IV, MassageBook scheduling, automatic online confirmations and reminders, manual intake distribution and verification, Stripe through MassageBook, independent Square payments and no current deposits. There is no established inventory system to migrate. Precise processor routes, automatic fee collection, calendar synchronization and mobile massage remain unverified.
- **Provider evidence.** The [public menu check](MASSAGEBOOK_INTEGRATION.md#public-menu-check) supports existing certificates and memberships. [MassageBook](MASSAGEBOOK_INTEGRATION.md), [Square](SQUARE_INTEGRATION.md) and [other capability assessments](ADDITIONAL_CAPABILITIES.md) distinguish published options from actual account permissions. Preserve current obligations and attribution. Verify entitlement, fees, contracts and behavior before relying on a new route.

## Release scope

**The owner approved a separately deployable informational site as the initial development scope.** Keep reviewed source in GitHub. Use static-first Astro, HTML, centralized CSS and TypeScript with minimal client scripts under the [architecture direction](ARCHITECTURE.md). Deliver approved Home, About, Services, Contact and Credits content, responsive navigation, recognizable styling, accessible actions, search metadata, legacy URLs, direct contact and the attributed MassageBook handoff with a visible alternative. Keep one booking authority. Visitors need no Golden Clover Recovery (GCR) account. The provider may require its own account.

The 31 core items cover all of R01–R03 plus R04.01–R04.02, R06.01–R06.02, R06.04–R06.08, R08.01 and R10.01–R10.02. Apply R14 and check the disabled state of every omitted feature. This scope requires no new forms, database, calendar sync, checkout, login, dashboard, analytics or embeds. Owner-approved public content settings and a documented manual suspension procedure can suffice initially. An earlier release still needs the applicable Phase 9 checks, Phase 10 authorization and a Phase 11 maintenance plan.

| Scope label | When the checks apply | Simplest starting point |
|---|---|---|
| Core | Initial scope above, repeated where later features affect the same behavior | Static content, direct links, private operational procedures and protected release rehearsal |
| Later | Separate release proposal, subject to scope approval | Use provider tools first. Evaluate messaging in Phase 5, commerce in 6, management in 7 and administration in 8. |
| Conditional | Only if included or the stated exposure exists. All related safeguards then apply before use. | Verify provider support and permissions first. Omit optional flows that cannot pass. |
| Deferred | No implementation phase assigned. Check continued absence and existing obligations. | Preserve issuer support. Seek a new decision before changing scope. |
| Excluded | Prohibited throughout under D11 | Keep out of every design, integration and fallback. |

**Later release boundaries**

- **Scheduling and communications.** R04 and R08 retain direct booking, existing provider reminders and direct Gmail and phone replies. Assess provider-native intake rules before new automation. Keep the established business number where feasible. No assumption of SMS synchronization, live availability access or guest booking support.
- **Transactions.** R05 is critical whenever the site collects money. Apply it with R07 before commerce. Compare hosted Square flows and the Web Payments SDK for eligible sales. Keep external payments, current certificates and issuer memberships supported independently. Online physical sales, shipping and pickup are outside the initial storefront.
- **Management and customer accounts.** Start with authorized provider records and manual supply, finance and promotion tracking where needed. R09 reporting can precede R13 self-service or accounting integration. Customer profiles confer no sign-in rights. Exclude automatic purchasing.
- **Administration.** R11 prioritizes operator tasks. Try existing dashboards against the approved tasks before custom development. Apply R06.09 to any private operation from its first use and R11.01 before custom privileged access. Decide access separately from shared layout preferences.

## Verification

Each numbered heading states the desired outcome and its purpose. Priority comes from the approved parent. For R14, Excluded is both scope and priority. The scope and [phase](ROADMAP.md) indicate proposed timing, including later retests. The line below each heading lists the applicable approved decisions and methods. **Needs** lists dependencies and open prerequisites. D14–D18 remain pending. Every child inherits its section’s privacy boundary and the applicable [security checklist](SECURITY.md) and [release gates](DATA_SECURITY_PRIVACY.md#release-gates). Each **A** and **B** identifier is one separately verifiable criterion. Check every assertion within it. Retain IDs when revising cases.

| Method | Proposed evidence and owner checklist |
|---|---|
| Review | Compare the named source, permission, approved example or expected calculation with the result. Business owner signs off on public facts, experience and operations. Technical owner verifies feasibility and controls. Keep permissions and professional advice private. |
| Devices | On Windows use the agreed desktop browsers, keyboard, screen reader and zoom. On an actual iPhone and iPad use Safari, touch, VoiceOver, rotation, enlarged text and reduced motion. Repeat the relevant tasks, including blocked resources and error states. Check touch target spacing, focus, status and recovery. Record browser, OS and result. |
| Output | Inspect source and generated files, metadata, links, redirects, caches and intercepted request attempts on an isolated preview. Compare fixtures before and after changes. Check loading, empty, error and success states. Block external writes and use synthetic markers for withheld fields. |
| Sandbox | Use synthetic records, authorized provider sandboxes or isolated substitutes. Compare expected records, amounts, deliveries, denied attempts and side effects at the authority. Simulate retries, concurrency and outages. Substitutes cannot prove account behavior. |
| Rehearse | Walk through responsibilities and simulate failures on a protected copy. Verify recovery, access and outstanding obligations against a known state. Demonstrate restoration whenever a case calls for it. |

Use applicable A and AA criteria from [WCAG 2.2](https://www.w3.org/TR/WCAG22/) as the design and testing target, including 1.4.3, 1.4.4, 1.4.10 and 1.4.11 (reference checked 2026-12-16). The cases highlight audit risks and do not establish conformance. Set measurable performance budgets, supported browser versions, monitoring thresholds and recovery objectives with the owners before the affected tests. No new numerical business or performance target is approved here.

For each candidate record revision, criterion ID, setup, device or provider, expected and actual outcome, reviewer and pass, fail, blocked or inapplicable with reason. Preserve sanitized evidence only. Missing approval, unavailable evidence or unproven provider behavior blocks the affected use. Require authorized sandbox verification of critical flows before any real transaction. After fixes repeat affected cases and shared safeguards. Build and type checks plus manual tests remain the default. Targeted automation may be proposed for high-risk behavior. Dedicated Playwright, Vitest and Lighthouse tooling remains deferred.

## Decisions and dependencies

1. **Review now.** Keep the [prioritized private questions](DATA_SECURITY_PRIVACY.md#owner-questions) open for existing payment eligibility, especially IV and combinations, disclosures, continuity, incident contacts and access recovery. An unresolved essential route blocks the affected release. No private account checks are authorized here.
2. **Before design and release.** D20 requires recognition and owner sign-off. Resolve the measured contrast issue through accessible variations. Approve assets, claims, prices and durations shown, location fields, map, directions, reviews, contact paths and verification targets separately. D16 covers applicable privacy review, D17 recovery and D18 hosting details for the Cloudflare target. D15 stays open until a safe migration.
3. **Before expanding.** Current automatic confirmation conflicts with the desired prior review under R04.04. Verify each channel and whether staff-assisted fallback is acceptable. Verify issuer support for money versus service gifts, guest booking options, deposit and reversal rules, messaging permissions and the value of custom admin. Compare the owner’s shared login preference with individually accountable access. D14 leaves the need for Supabase and its suitability open. D18 leaves APIs, catalog, booking, communications and admin identity open.
4. **Across phases.** Apply the D10 and D19 target of zero additional fixed monthly website infrastructure cost and the [paid service review](PROJECT_OVERVIEW.md#free-first-development-and-operations). Reuse a verified provider capability if it passes the same applicable cases. Never lower a required safeguard to meet the cost target. D01, D02, D08 and D12 govern reviews, tests and release authority. D13 concerns model preferences only.

## Independent feature management

**Owner-approved requirement under R03 · [D21](DECISIONS.md#2026-12-17--independent-feature-management).** Throughout the website’s lifecycle, each optional page, component, content section, business service, integration and administrative tool must support independent development, private preview, activation, deactivation, maintenance and restoration. Apply this to future features as well. Limit effects to the chosen feature and necessary dependencies. Preserve customer obligations and mandatory safeguards in every state.

**Proposed verification.** R03.05–R03.10 cover twelve scenarios. Start with all optional features off, change one at a time, then sample combinations that share a layout, dependency, permission or provider. Include each critical dependency in working and failed states. Keep the focused [eight map, location and review combinations](DATA_SECURITY_PRIVACY.md#embedded-services-and-location-privacy). There is no requirement to test every possible combination across the site.

Use the smallest suitable [control](ARCHITECTURE.md#feature-controls) and rehearse its actual change process. For static content, compare builds and approved preview deployments. Check runtime actions, queues and administrative controls when present. Test existing provider obligations through synthetic examples and authorized rehearsals. These are Core safeguards from the first applicable release. They do not require building future systems to launch the informational site.

## Coverage map

Follow a requirement link to its phase, approved decisions, method and two acceptance criteria. The evidence column points back to the relevant need or audit finding. Repeated links indicate shared checks, counted once.

| Area | Requirements | Evidence |
|---|---|---|
| 1. Public pages and navigation | [R01.01](#r0101-make-every-page-reachable), [R10.02](#r1002-protect-inbound-links-and-service-anchors) | [Page routes](WEBSITE_AUDIT.md#site-structure-and-route-map) |
| 2. Brand recognition and consistency | [R02.01](#r0201-protect-image-rights-and-customer-trust), [R02.03](#r0203-retain-recognizable-branding), [R03.02](#r0302-keep-presentation-consistent-as-features-grow) | [Brand comparison](DESIGN_SYSTEM.md#how-to-compare-the-options) |
| 3. Responsive design and accessibility | [R01.04](#r0104-keep-layouts-usable-across-devices), [R01.05](#r0105-support-keyboard-and-assistive-technology), [R01.06](#r0106-make-actions-and-information-distinguishable), [R03.03](#r0303-respect-motion-preferences-and-loading-limits), [R03.08](#r0308-keep-layouts-complete-in-every-supported-state) | [Overflow, focus, contrast and missing alternatives](WEBSITE_AUDIT.md#browser-and-accessibility-results) |
| 4. Modularity and maintenance | [R03.01](#r0301-change-shared-content-once), [R03.02](#r0302-keep-presentation-consistent-as-features-grow), [R03.04](#r0304-keep-provider-changes-affordable-and-reversible), [R03.05](#r0305-change-one-feature-without-disturbing-others), [R03.06](#r0306-contain-dependency-and-provider-failures), [R03.07](#r0307-isolate-unfinished-work-and-privileged-changes) | [Repeated markup](WEBSITE_AUDIT.md#markup-and-shared-code) and [D21](DECISIONS.md#2026-12-17--independent-feature-management) |
| 5. Business facts, services and locations | [R01.02](#r0102-help-customers-compare-services), [R01.03](#r0103-keep-location-disclosure-under-owner-control), [R02.02](#r0202-keep-business-facts-and-claims-accurate) | [Service records](CONTENT_INVENTORY.md#service-records) |
| 6. Scheduling and continuity | [R04.01](#r0401-preserve-the-booking-handoff), [R04.02](#r0402-protect-current-appointments-and-obligations), [R04.03](#r0403-avoid-conflicting-appointments), [R04.06](#r0406-provide-safe-secondary-calendar-visibility), [R12.01](#r1201-evaluate-unified-booking-without-disrupting-care) | [Booking route and attribution](MASSAGEBOOK_INTEGRATION.md#current-integration-baseline) |
| 7. Mobile visits and travel | [R04.05](#r0405-allow-time-for-mobile-visits) | [Scheduling goals](BUSINESS_OPERATIONS.md#b-appointments-and-scheduling) |
| 8. Intake, consent and approval | [R04.04](#r0404-obtain-approval-before-confirming-new-or-guest-bookings), [R04.07](#r0407-check-intake-and-consent-for-the-correct-recipient) | [Channel limits](MASSAGEBOOK_INTEGRATION.md#approval-and-channel-options) |
| 9. Payments, deposits, cancellations and refunds | [R05.01](#r0501-restrict-payment-routes-by-service), [R05.02](#r0502-collect-payment-without-exposing-card-data), [R05.03](#r0503-charge-and-fulfill-once), [R05.04](#r0504-separate-deposits-authorizations-and-approval), [R05.05](#r0505-manage-cancellation-and-saved-method-permissions), [R05.06](#r0506-reconcile-invoices-balances-and-refunds) | [Two payment paths](SQUARE_INTEGRATION.md#massagebook-and-square-together) |
| 10. Storefront, certificates and memberships | [R04.02](#r0402-protect-current-appointments-and-obligations), [R07.01](#r0701-offer-eligible-digital-purchases-to-guests), [R07.02](#r0702-sell-the-promised-kind-of-gift), [R07.03](#r0703-issue-deliver-and-redeem-value-once), [R07.05](#r0705-preserve-memberships-without-adding-a-billing-program) | [Gifts and entitlements](SQUARE_INTEGRATION.md#digital-storefront-and-gifts) |
| 11. Promotions, discounts and prepaid offers | [R05.04](#r0504-separate-deposits-authorizations-and-approval), [R07.04](#r0704-apply-promotions-and-prepaid-bundles-fairly), [R08.03](#r0803-keep-promotions-under-business-owner-control) | [Pricing goals](BUSINESS_OPERATIONS.md#c-payments-and-checkout) |
| 12. Profiles, guests and accounts | [R07.01](#r0701-offer-eligible-digital-purchases-to-guests), [R09.01](#r0901-organize-customer-records-without-merging-strangers), [R09.02](#r0902-correct-records-and-respect-retention-limits), [R13.01](#r1301-let-customers-claim-only-their-own-history) | [Guest and account limits](ADDITIONAL_CAPABILITIES.md#b-customer-management) |
| 13. Communications, reminders and consent | [R08.01](#r0801-let-visitors-reach-the-business-directly), [R08.02](#r0802-send-one-appropriate-notice-per-event), [R08.03](#r0803-keep-promotions-under-business-owner-control), [R08.04](#r0804-keep-replies-on-the-right-channel) | [Channel options](ADDITIONAL_CAPABILITIES.md#a-customer-communications) |
| 14. Inventory, forecasts and purchasing | [R09.03](#r0903-know-actual-stock-and-its-condition), [R09.04](#r0904-estimate-consumption-without-corrupting-counts), [R09.05](#r0905-plan-resupply-while-keeping-purchases-manual) | [Supply controls](ADDITIONAL_CAPABILITIES.md#c-inventory-and-business-supplies) |
| 15. Accounting, finances and analytics | [R09.06](#r0906-reconcile-income-and-expenses-once), [R09.07](#r0907-explain-performance-and-uncertainty), [R09.08](#r0908-support-professional-reporting-and-portability), [R13.02](#r1302-evaluate-specialist-tools-only-for-a-justified-need), [R13.03](#r1303-keep-optional-growth-features-off) | [Reporting goals](BUSINESS_OPERATIONS.md#f-accounting-and-business-analytics) |
| 16. Administration and customization | [R11.02](#r1102-make-routine-administration-usable-on-the-go), [R11.03](#r1103-edit-content-without-unintended-publication), [R11.04](#r1104-prioritize-reminders-and-critical-alerts), [R11.05](#r1105-keep-workflow-automation-under-human-control), [R03.09](#r0309-preserve-obligations-and-restore-settings-safely) | [Owner tasks](BUSINESS_OPERATIONS.md#g-administrative-workflows-and-automation) |
| 17. Administrative access and authority | [R06.09](#r0609-protect-private-application-operations), [R11.01](#r1101-protect-every-administrative-action) | [Identity safeguards](DATA_SECURITY_PRIVACY.md#access-identity-and-recovery) |
| 18. SEO and discoverability | [R10.01](#r1001-publish-accurate-search-results), [R10.02](#r1002-protect-inbound-links-and-service-anchors), [R10.03](#r1003-maintain-local-discovery-with-existing-tools), [R10.04](#r1004-measure-discovery-without-tracking-sensitive-visits), [R03.05](#r0305-change-one-feature-without-disturbing-others) | [Search gaps](WEBSITE_AUDIT.md#performance-and-discovery) |
| 19. Privacy, cybersecurity and fraud | [R01.03](#r0103-keep-location-disclosure-under-owner-control), [R05.03](#r0503-charge-and-fulfill-once), [R06.01](#r0601-limit-every-disclosure-to-an-approved-purpose), [R06.02](#r0602-prevent-requests-from-disabled-features), [R06.03](#r0603-make-optional-maps-and-reviews-safe-to-use), [R06.04](#r0604-keep-environments-and-public-source-separate), [R06.09](#r0609-protect-private-application-operations), [R07.03](#r0703-issue-deliver-and-redeem-value-once), [R14.01](#r1401-exclude-chatbots-and-custom-medical-records), [R03.07](#r0307-isolate-unfinished-work-and-privileged-changes) | [Risk register](DATA_SECURITY_PRIVACY.md#risk-register) |
| 20. Backup, restoration and continuity | [R04.02](#r0402-protect-current-appointments-and-obligations), [R06.05](#r0605-restore-each-system-from-a-known-state), [R06.06](#r0606-detect-and-contain-incidents), [R03.09](#r0309-preserve-obligations-and-restore-settings-safely) | [Recovery limits](DATA_SECURITY_PRIVACY.md#recovery-and-incident-handling) |
| 21. Suspension and feature controls | [R06.02](#r0602-prevent-requests-from-disabled-features), [R06.06](#r0606-detect-and-contain-incidents), [R07.01](#r0701-offer-eligible-digital-purchases-to-guests), [R11.06](#r1106-suspend-features-and-reopen-safely), [R03.05](#r0305-change-one-feature-without-disturbing-others), [R03.09](#r0309-preserve-obligations-and-restore-settings-safely), [R03.10](#r0310-fail-safely-and-control-emergency-recovery) | [External sales](SQUARE_INTEGRATION.md#external-sales-and-checkout-choices) |
| 22. Performance, reliability and compatibility | [R01.04](#r0104-keep-layouts-usable-across-devices), [R03.03](#r0303-respect-motion-preferences-and-loading-limits), [R04.01](#r0401-preserve-the-booking-handoff), [R06.07](#r0607-release-and-roll-back-safely), [R03.06](#r0306-contain-dependency-and-provider-failures), [R03.08](#r0308-keep-layouts-complete-in-every-supported-state) | [Media and fonts](ASSET_INVENTORY.md#existing-visual-language) |
| 23. Cost and provider portability | [R03.04](#r0304-keep-provider-changes-affordable-and-reversible), [R09.08](#r0908-support-professional-reporting-and-portability), [R12.01](#r1201-evaluate-unified-booking-without-disrupting-care) | [Spending policy](PROJECT_OVERVIEW.md#free-first-development-and-operations) |
| 24. Testing, deployment, rollback and upkeep | [R06.04](#r0604-keep-environments-and-public-source-separate), [R06.05](#r0605-restore-each-system-from-a-known-state), [R06.07](#r0607-release-and-roll-back-safely), [R06.08](#r0608-maintain-the-released-scope), [R03.07](#r0307-isolate-unfinished-work-and-privileged-changes), [R03.10](#r0310-fail-safely-and-control-emergency-recovery) | [Migration checks](WEBSITE_AUDIT.md#migration-checklist-for-a-future-approved-preview) |

## Risk coverage

Numbers follow the [Step 1.9 register](DATA_SECURITY_PRIVACY.md#risk-register), which retains severity, likelihood and responsibility. Use these existing cases when a change affects a risk.

| Risk | Checks |
|---|---|
| 1. Ineligible payment route | R05.01, R04.02 |
| 2. Sensitive disclosure | R01.03, R04.05, R04.06, R06.01, R06.02, R08.02 |
| 3. Premature confirmation | R04.04, R05.04 |
| 4. Conflicting calendars | R04.03, R04.06 |
| 5. Public source or deployment exposure | R06.04, R06.07 |
| 6. Unauthorized access | R03.07, R06.09, R11.01 |
| 7. Loss of records or rights | R03.09, R04.02, R06.05, R09.02, R12.01 |
| 8. Duplicate collection or credit | R05.03, R05.06, R07.03, R07.05 |
| 9. Incomplete suspension | R03.09, R03.10, R06.05, R06.06, R06.07, R11.06 |
| 10. Unsafe guest linking | R13.01, R06.09 |
| 11. Unauthorized or duplicate notices | R08.02, R08.03 |

## R01 Public experience

Publish only business-owner-approved fields. Treat address, directions, map and review permissions independently. Use the [embed test matrix](DATA_SECURITY_PRIVACY.md#embedded-services-and-location-privacy) for R01.03 and R06.02–R06.03.

### R01.01 Make every page reachable

**Core · Priority Critical · Phase 4** · D03 D08 · Devices

**Needs** — Approved navigation and legacy routes.

- **R01.01-A** From Home reach About, each service, Contact, booking and Credits, then return without browser history. Each service link names its target and lands below any sticky header.
- **R01.01-B** With scripts blocked, menu controls unavailable or a deep link opened directly, content and ordinary links remain usable. Unknown paths offer a safe way home without echoing input.

### R01.02 Help customers compare services

**Core · Priority Critical · Phase 4** · D03 D07 · Review + Output

**Needs** — Approved public fields and R02.02.

- **R01.02-A** For each active category, Home and Services agree on name, summary, location eligibility and booking destination. Toggle price and duration independently and compare all occurrences with the approved record.
- **R01.02-B** Withhold a field or retire a service. Its private values or inactive offer disappear from public output and discovery links. Resolve stale links to an approved replacement or explanatory page.

### R01.03 Keep location disclosure under owner control

**Core · Priority Critical · Phase 4** · D03 D04 · Review + Output

**Needs** — Per-location publication choices, D16.

- **R01.03-A** Given separate choices for location details, map and reviews, when one changes, then only approved fields appear across Contact, footers, directions and metadata. Change a public address or add a second location. Only the intended record changes. An address can stay visible with the map off.
- **R01.03-B** With a location withheld, no address, coordinates, directions target, image metadata or map query can reconstruct it. Reject incompatible settings. Suppress any revealing feature. Unrelated permitted reviews and the attributed booking link remain independently available.

### R01.04 Keep layouts usable across devices

**Core · Priority Critical · Phase 3–4** · D04 D08 · Devices

**Needs** — Approved responsive layouts.

- **R01.04-A** At all 14 audited widths, including 320, 390, 900 and 1,024 CSS pixels, and on both mobile orientations, text and actions fit without overlap, clipping or page-wide horizontal scrolling.
- **R01.04-B** At 200% text size and separately at 320 CSS pixels for vertically scrolling pages, the same tasks remain possible. A long service name, failed image or enlarged system font cannot cover actions. Confine essential two-dimensional content to its own region.

### R01.05 Support keyboard and assistive technology

**Core · Priority Critical · Phase 3–4** · D04 D08 · Devices + Output

**Needs** — Page and component state list.

- **R01.05-A** Tab through each route in reading order with visible, unobscured focus. Inspect landmarks, headings, link names, image alternatives, frame titles, form labels and announced status changes with a screen reader.
- **R01.05-B** Open a menu, press Escape and verify focus returns. No trap or hidden focus after resizing. Where inputs exist, invalid entries identify the field and correction without exposing sensitive values.

### R01.06 Make actions and information distinguishable

**Core · Priority Critical · Phase 3–4** · D08 D20 · Devices + Review

**Needs** — Candidate palette and state samples.

- **R01.06-A** Measure applicable WCAG AA text contrast of at least 4.5 to 1 for normal text and 3 to 1 for large text. Check required graphical and control indicators at 3 to 1 against adjacent colors, subject to WCAG exceptions.
- **R01.06-B** Repeat on gradients, overlays, hover, focus and visited states, especially booking, directions and credits. Color alone cannot indicate errors or state. Reject failing combinations before design sign-off.

## R02 Content and visual identity

Follow the [design system](DESIGN_SYSTEM.md) and [asset review](ASSET_INVENTORY.md#owner-review-order). Keep consent evidence and the owner’s screenshot archive outside public source.

### R02.01 Protect image rights and customer trust

**Core · Priority Critical · Phase 3–4** · D03 D20 · Review + Output

**Needs** — Asset inventory and private evidence of permission.

- **R02.01-A** Every used image, logo, platform mark and font has verified origin, reuse and modification rights, applicable releases and matching credits. Confirm authentic imagery with the owner.
- **R02.01-B** Missing permission blocks that asset. Use a cleared alternative or omit it. Inspect derivatives for private metadata and exclude originals, releases and reference archives from public output.

### R02.02 Keep business facts and claims accurate

**Core · Priority Critical · Phase 3–4** · D03 D11 · Review + Output

**Needs** — Owner fact sheet and qualified review where applicable, D16.

- **R02.02-A** Compare hours, practitioner details, coverage, contact actions, eligibility language and approved policies across routes. Record review of massage, prenatal, IV and combined-service claims before reuse.
- **R02.02-B** An unverified claim, conflicting hours or unsupported mobile offering cannot appear as fact. Remove it or hold the affected release until reviewed. Never solicit medical details to resolve a public inquiry.

### R02.03 Retain recognizable branding

**Core · Priority Critical · Phase 3** · D03 D20 · Review + Devices

**Needs** — Owner-held references and approved assets.

- **R02.03-A** Compare Faithful, Refined and Contemporary Evolution with the same content and tasks. Map original gold, periwinkle or indigo and warm neutrals to retained colors or close variations. Identify the clover and approved imagery in each comparison.
- **R02.03-B** Require recorded business-owner approval of recognition, palette, type, hierarchy, navigation and representative responsive layouts. If recognition or accessibility fails, revise and repeat. No option is preselected.

## R03 Shared components and operating costs

The public build consumes only approved content. Keep credentials, internal settings and provider privileges outside browser code and Git.

### R03.01 Change shared content once

**Core · Priority Critical · Phase 2–4** · D04 D12 · Output

**Needs** — Approved Astro structure and public field list.

- **R03.01-A** Inspect static Astro output and HTML, CSS and TypeScript sources. Shared layouts, navigation, cards, forms where applicable, notices and actions use reusable components. A sample hours change reaches every intended view from one source.
- **R03.01-B** Remove an optional field and provide an invalid booking URL in separate fixtures. Omit the first without empty labels and reject the unsafe URL before publication. No private configuration ships to browsers.

### R03.02 Keep presentation consistent as features grow

**Core · Priority Critical · Phase 3–4** · D04 D20 · Review + Output + Devices

**Needs** — R02.03 and a component inventory.

- **R03.02-A** Trace typography, spacing, color, layout, focus and motion to centralized CSS tokens. Compare computed styles with approved examples on all shared components and later GCR-controlled screens, including a complementary admin view.
- **R03.02-B** Change one token in a fixture. All intended uses update without editing individual pages. Flag unexplained local overrides, font weight mismatches and provider presentation limits for review.

### R03.03 Respect motion preferences and loading limits

**Core · Priority Critical · Phase 3–4** · D04 D08 D20 · Devices + Output

**Needs** — Owner-approved effects, budgets, test profile and comparison plan.

- **R03.03-A** Each retained effect has a stated purpose. Measure transferred bytes, main content render time and interaction delay against the baseline on the same device and network profile. Each must meet its approved budget. Inspect image sizes, fallback fonts and script use.
- **R03.03-B** With reduced motion, skip nonessential transitions and animation. With failed scripts or blocked fonts, headings, actions and feedback stay visible. Remove effects that exceed approved budgets. Missing performance criteria remain open for approval.

### R03.04 Keep provider changes affordable and reversible

**Core · Priority Critical · Phase 2–11** · D05 D10 D19 · Review + Output

**Needs** — Feature need, expected use and exit route.

- **R03.04-A** For each dependency document business need, entitlement, limits, one-time, recurring and usage costs, free alternatives, maintenance, fallback and export or replacement. Demonstrate removal of an optional adapter without losing public content or direct booking.
- **R03.04-B** Block unapproved spend, new frameworks, storage or credentials. If a free option cannot meet a required safeguard, defer the affected feature or obtain explicit approval for a justified exception.

### R03.05 Change one feature without disturbing others

**Core · Priority Critical · Phase 2–11** · D04 D19 D21 · Review + Output

**Needs** — R03.01, centralized settings, approved defaults and an inventory of routes, assets and environments.

- **R03.05-A** Enable one eligible feature in a protected environment. Compare before and after. Only declared pages, actions and dependencies change. Verify the task succeeds, unrelated settings and behavior stay unchanged and production remains untouched.
- **R03.05-B** Disable it. Verify disabled offers and unfinished content are absent from public pages, navigation, site search, sitemap and structured data. On cold and warm loads verify zero feature-only downloads, scripts, dependencies, hints or external requests. Old links lead to a safe fallback. Direct URLs, APIs and alternate routes cannot start disabled work, even with a previously valid session. Track removal of stale external search entries separately.

### R03.06 Contain dependency and provider failures

**Core · Priority Critical · Phase 2–11** · D04 D07 D21 · Output + Rehearse

**Needs** — R03.05, declared prerequisites, affected dependents and approved fallbacks.

- **R03.06-A** Disable a required dependency. Show affected features before confirmation. Reject an unsafe change or stop only dependent actions. For example, when gift issuance stops, no new gift sale can collect payment. Unrelated services still work. Reject circular dependencies.
- **R03.06-B** Simulate an outage or fault in an optional module. The rest of the page and navigation still work. A failed reviews frame leaves direct booking available. If booking itself fails, show the R04.01 contact alternative without confirming a slot or starting a second calendar.

### R03.07 Isolate unfinished work and privileged changes

**Core · Priority Critical · Phase 2–11** · D02 D04 D09 D21 · Review + Output + Rehearse

**Needs** — R06.04, environment permissions and an authorized review path.

- **R03.07-A** Modify an unfinished module and preview it privately with synthetic data. Only authorized reviewers can reach it. Build and verify an unrelated release without that module. Find no drafts, unfinished components or confidential settings in public assets or caches and no live writes from preview.
- **R03.07-B** In isolation, try unauthorized activation via a client flag, direct URL, API, alternate route or stale session. Obtain no protected content, confidential configuration, state change or side effect. Repeat during maintenance and restoration. Reject any setting that bypasses authentication, authorization, privacy, consent, fraud checks or payment validation.

### R03.08 Keep layouts complete in every supported state

**Core · Priority Critical · Phase 3–11** · D04 D08 D20 D21 · Devices + Output

**Needs** — R01.04–R01.06, R03.02 and representative layouts approved by the business owner.

- **R03.08-A** With all optional features off, reach each core page, service, contact action and attributed booking link. Count no broken links, orphan headings, empty layout regions, dead controls or focus stops on hidden items.
- **R03.08-B** Compare the same tasks with one feature, selected combinations and a maintenance notice. On Windows, iPhone and iPad verify approved spacing, hierarchy and contrast, no clipping or unintended scrolling, keyboard and touch access, and a visible logical focus destination when a control disappears.

### R03.09 Preserve obligations and restore settings safely

**Core · Priority Critical · Phase 2–11** · D06 D07 D09 D21 · Review + Rehearse

**Needs** — R04.02, R06.05, restricted configuration history and responsible operators for each provider.

- **R03.09-A** Pause new activity. Compare appointment records, outstanding obligations, gift certificates, membership entitlements, financial and transaction history, inventory history and required audit records before and after. Counts and balances must match except for verified intervening activity. Demonstrate authorized support, redemption, refunds, disputes and recovery.
- **R03.09-B** Restore a previous setting for review. Record actor, time, reason, scope, prior and resulting state and outcome. Keep emergency suspensions in force. Require current owner authorization, dependency and safety checks, provider readiness and reconciliation of existing obligations before reactivation. Resume only the approved function. On conflict keep it paused without reversing records or restarting old jobs.

### R03.10 Fail safely and control emergency recovery

**Core · Priority Critical · Phase 2–11** · D02 D05 D21 · Output + Rehearse

**Needs** — R03.05, R06.06, R06.07, designated responders and approved suspension and reopening procedures.

- **R03.10-A** Supply missing, invalid, conflicting and unavailable configuration. No optional feature becomes enabled by default. Reject unsafe deployments, stop affected new operations when safety is uncertain and alert the operator privately. Preserve unaffected core tasks and authorized recovery access.
- **R03.10-B** Rehearse a single-feature stop and master suspension. Clear controlled caches and test stale clients and direct routes. Block affected new work at execution. Hold affected jobs and queues. Check each provider separately. Reconcile in-flight transactions once and retain protected support. Verify the stop survives restoration under R06.05-B. Reopen in authorized stages under R03.09-B. Recheck intent, expiry, consent and duplication before releasing held work. Verify no duplicate charges, sends or bookings.

## R04 Scheduling and care boundaries

MassageBook remains authoritative. Keep health information, signatures and precise visit details within approved systems. Check [provider limits](MASSAGEBOOK_INTEGRATION.md#operational-options) before promising any change.

### R04.01 Preserve the booking handoff

**Core · Priority Critical · Phase 4–5** · D07 D12 · Output + Devices

**Needs** — Audited destination and R06.01.

- **R04.01-A** Map all twelve legacy booking entry points to equivalent actions. Each retained route opens the approved MassageBook service list with `ncf_source=friendly_url` and `src=external` intact, no new personal parameters and no script dependency.
- **R04.01-B** When optional widgets are off, booking stays reachable. Simulate provider outage. Keep an approved contact alternative visible before handoff, promise no slot and write no local appointment. Do not infer external success from a click.

### R04.02 Protect current appointments and obligations

**Core · Priority Critical · Phase 4–5** · D06 D07 · Review + Rehearse

**Needs** — Existing issuer and processor responsibilities, D16.

- **R04.02-A** Trace an existing booking, form, prepayment, certificate and membership through a site change on paper. Each retains one provider authority and an accessible change, cancellation, redemption or support route. Check routing for existing balances and saved-method permissions. No re-enrollment is required by GCR.
- **R04.02-B** If a route or obligation cannot be accounted for, block the change. Never copy saved methods, recreate credits or start duplicate reminders, renewals or payment collection.

### R04.03 Avoid conflicting appointments

**Conditional · Priority Critical · Phase 5** · D07 · Sandbox

**Needs** — Supported scheduling access, hours, exceptions and D18.

- **R04.03-A** An eligible returning customer can request an available slot. Recheck the authoritative schedule at commitment. Rebooking can reuse permitted details only after verification. A move or cancellation updates exactly one reservation and releases only the appropriate time.
- **R04.03-B** Two channels request the same slot, or a block appears after display. At most one booking succeeds. On stale data or timeout, check the provider before retry or use staff assistance with no new confirmation.

### R04.04 Obtain approval before confirming new or guest bookings

**Conditional · Priority Critical · Phase 5** · D07 D09 · Sandbox + Review

**Needs** — Proven channel controls, approved hold, decline and refund rules.

- **R04.04-A** Given a guest, new customer or new account, when a request is submitted, then it stays unconfirmed even if prepaid. Only authorized approval confirms it once. Test direct, staff and referral routes, including a first visitor marked existing after buying a gift.
- **R04.04-B** A declined or expired request cannot confirm. Reconcile payment and slot under approved rules. If any route bypasses review, withhold the new workflow and its promise. Evaluate assisted requests. No change to the existing handoff is implied.

### R04.05 Allow time for mobile visits

**Conditional · Priority Critical · Phase 5** · D07 D11 · Sandbox + Review

**Needs** — Approved travel area, service eligibility, setup and buffer rules.

- **R04.05-A** Check inside, outside and boundary locations using synthetic data. Only eligible services with enough travel, setup and recovery time before and after adjacent visits are offered. Restrict the visit address to the assigned practitioner and approved retention needs.
- **R04.05-B** Unknown address, missing buffer or a neighboring appointment change prevents automatic acceptance. Route to staff without exposing customer locations to maps. Advanced routing needs separate review.

### R04.06 Provide safe secondary calendar visibility

**Conditional · Priority Critical · Phase 5** · D07 · Sandbox

**Needs** — Calendar permissions, approved fields and direction controls, D16 D18.

- **R04.06-A** Test Google Calendar visibility with a dedicated business calendar and minimal busy blocks. For each permitted direction compare creation, moves and cancellations across time zones and clock transitions. Confirm correct times, one event per intended change, necessary buffers and zero writes in a disabled direction.
- **R04.06-B** Delays, duplicate blocks or ambiguous times cannot open availability. Keep MassageBook authoritative and personal events separate. If minimal business-only visibility cannot be verified, leave synchronization off.

### R04.07 Check intake and consent for the correct recipient

**Conditional · Priority Critical · Phase 5** · D07 D11 · Review + Sandbox

**Needs** — Approved provider, service-to-form mapping, versions and reviewer, D16.

- **R04.07-A** For each applicable service, guest, combination and gift recipient, route the correct form and signature request to the person receiving care. Compare manual and supported provider delivery against the same service rules. The owner can verify completion in the approved system. No answers or signatures enter GCR.
- **R04.07-B** A changed visit, short-notice request, missed reminder, prior unrelated form or expired consent triggers manual review. Neither payment nor form delivery grants clinical clearance. Keep provider distribution if automation is unsuitable.

## R05 Payments and adjustments

Check [service eligibility](SQUARE_INTEGRATION.md#service-eligibility-and-privacy) before expanding collection. Preserve provider custody of cards, consent and refund authority. Restrict payment references and exception handling to approved roles.

### R05.01 Restrict payment routes by service

**Conditional · Priority Critical · Phase 5–6** · D06 D07 · Review + Sandbox

**Needs** — Route inventory and qualified eligibility review, D16 D18.

- **R05.01-A** Match each service and combination to documented processor permissions. Include direct, staff, referral, later payment, invoice, deposit, gift, recurring and saved-card cases. Verify restrictions even on follow-up prepayment links.
- **R05.01-B** Unknown or prohibited routes cannot be offered or relabeled. If a provider can still collect independently, flag exposure privately and hold the affected change for an approved resolution.

### R05.02 Collect payment without exposing card data

**Later · Priority Critical · Phase 6** · D06 · Sandbox + Output

**Needs** — R05.01, hosted or SDK choice and applicable PCI review.

- **R05.02-A** A permitted guest or returning buyer sees the business identity, amount and payment purpose. Only Square-hosted or Square-controlled inputs handle cards. Verify price, quantity, currency, discounts, applicable tax, availability and total at a trusted server.
- **R05.02-B** Reject altered, expired or unavailable offers. Raw card values never reach GCR inputs, servers, analytics, storage or logs. An unsupported wallet or blocked SDK gives a permitted alternative or a safe stop.

### R05.03 Charge and fulfill once

**Later · Priority Critical · Phase 6** · D06 · Sandbox

**Needs** — Order and payment references, signature verification and durable retry records.

- **R05.03-A** Verify processor, seller, order, amount, currency and final capture server-side before fulfillment. Authenticate events against the original body and destination. Repeat a submission with the same idempotency key and replay the notification by event ID. Count one charge and one fulfillment.
- **R05.03-B** Forged, duplicate, reversed or out-of-order events and a success redirect cannot authorize delivery. On timeout recheck provider state first. Hold ambiguous orders and reconcile without a second debit.

### R05.04 Separate deposits, authorizations and approval

**Conditional · Priority Critical · Phase 5–6** · D06 D07 · Sandbox + Review

**Needs** — R04.04 where applicable, selection rules, consent and processor support.

- **R05.04-A** Run configured new, individually designated, exempt and authorized override cases. Show terms before payment. A deposit reduces the balance once. An uncaptured hold is never booked as revenue. Neither confirms a pending appointment.
- **R05.04-B** An expired authorization, an unauthorized override or an unavailable deposit option stops collection. On decline or rescheduling reconcile the hold or deposit under approved terms before any new charge.

### R05.05 Manage cancellation and saved-method permissions

**Conditional · Priority Critical · Phase 5–6** · D06 D07 · Review + Sandbox

**Needs** — Approved configurable policy and supported consent records, D16.

- **R05.05-A** Authorized staff can configure terms, disclose applicable fees before booking and review exceptions. Saving a method requires separate opt-in through an approved provider. Verify consent version, purpose, appointment and permitted method for each charge. Test cancellation and no-show decisions separately.
- **R05.05-B** Revoked, absent or mismatched authority blocks collection. Never reuse a purpose-limited method for another charge. Automatic charging remains unverified. Use authorized manual review.

### R05.06 Reconcile invoices, balances and refunds

**Later · Priority Critical · Phase 6** · D06 · Sandbox

**Needs** — R05.03, approved receipt sender and original transaction access.

- **R05.06-A** Trace a request, advance or post-visit payment, optional checkout or post-visit tip and outstanding invoice through a branded receipt and settlement. Compare partial and full refunds against remaining refundable amounts and original tenders.
- **R05.06-B** Reject duplicate or excessive refunds. A pending refund or dispute remains visible for reconciliation. Never recharge an independently paid visit to record it. Retain case-by-case provider handling.

## R06 Security and continuity

Protect public output, preview access and recovery material from the first release. Apply [incident and recovery controls](DATA_SECURITY_PRIVACY.md#recovery-and-incident-handling) to every dependency in scope.

### R06.01 Limit every disclosure to an approved purpose

**Core · Priority Critical · Phase 2–10** · D05 D11 · Review + Output

**Needs** — Data flow inventory, professional and contractual review as applicable, D16.

- **R06.01-A** List purpose, authority, recipients, permitted fields, permissions, retention, deletion and incident responsibility for each enabled flow, including hosting, requests, logs and provider handoffs. Match notices and agreements to the approved scope.
- **R06.01-B** Unknown coverage or an extra field blocks that flow. Omit unapproved forms and trackers. Escalate unresolved mandatory routes before release. No custom clinical intake or unsupported compliance claim.

### R06.02 Prevent requests from disabled features

**Core · Priority Critical · Phase 4–10** · D04 D07 · Output + Devices

**Needs** — R01.03, R06.01 and the embed test matrix.

- **R06.02-A** With maps, reviews or another third-party feature disabled, load, scroll, navigate and revisit. Count zero requests or connection hints attributable to each disabled feature, including through scripts, frames, proxies and cached pages.
- **R06.02-B** Search generated assets, metadata, markup, links, requests, logs and caches for withheld synthetic markers. Any match or hidden active embed fails release. Keep direct booking usable without automatically contacting the reviews service.

### R06.03 Make optional maps and reviews safe to use

**Conditional · Priority Critical · Phase 4–5** · D04 D07 · Devices + Output

**Needs** — Per-feature approval, public location scope, content rights and provider terms, D16.

- **R06.03-A** For each enabled mode, only approved destinations and fields are used after any required consent. Frames have descriptive titles and keyboard exits. An approved directions link uses only the public destination after deliberate selection.
- **R06.03-B** Block each provider or decline consent independently. Show a usable local alternative or omit the panel. No empty frame, tracking retry or unapproved review copy. A withheld location cannot leak through a map or review.

### R06.04 Keep environments and public source separate

**Core · Priority Critical · Phase 2–10** · D02 D04 D05 D12 · Output + Review

**Needs** — Protected preview and deployment plan under D18, existing visibility until D15.

- **R06.04-A** Check the public diff for secrets. Review dependency locks, privileges and output. Only intended build assets publish. Verify HTTPS, approved headers, denial of unauthorized preview access on every route and separate sandbox credentials with live writes disabled.
- **R06.04-B** A synthetic secret, private file, unintended debug output or unsafe dependency blocks promotion. Revoke exposed credentials through the approved response plan. Preserve production and repository visibility pending authorization.

### R06.05 Restore each system from a known state

**Core · Priority Critical · Phase 2–10** · D05 D12 · Rehearse

**Needs** — Scope-specific loss and downtime objectives, custody, schedule and D17.

- **R06.05-A** Restore source and assets independently in isolation. Rebuild a known revision and verify critical paths. For later data verify approved exports, encrypted copies, separate keys, integrity, access and provider recovery limits. Time each recovery and compare data loss and downtime with approved limits.
- **R06.05-B** Simulate missing files, stale backups and provider outages. Report gaps, exercise the continuity procedure and hold unsafe writes. With an emergency stop active, separately restore an earlier build, deployment, configuration revision and backup that each allowed the feature. Verify zero reactivation via pages, direct requests, caches or jobs. If current suspension status is unknown, keep the feature off. Reapply withdrawals and deletions before reopening under R03.09-B. An export alone cannot prove restoration.

### R06.06 Detect and contain incidents

**Core · Priority Critical · Phase 2–11** · D02 D05 · Rehearse + Review

**Needs** — Private contacts, responsibilities, thresholds and escalation rules, D16 D17.

- **R06.06-A** Walk through a disclosure, outage and loss of access. Record detection, containment, minimal evidence, escalation, assessment of notice duties and owner-approved restoration. Verify a generic alert reaches the designated test recipient.
- **R06.06-B** If alerts fail, test the alternate escalation route. Rehearse manually withdrawing one feature and the whole public site, checking caches, maintenance messaging and recovery access. Verify external booking and payment routes separately. Do not expose details on public pages, in notifications or in Git. Reopen only after independent checks and reconciliation.

### R06.07 Release and roll back safely

**Core · Priority Critical · Phase 4–10** · D01 D02 D05 D08 D12 · Output + Devices + Rehearse

**Needs** — Release manifest, protected rehearsal, R06.05 and owner authorization.

- **R06.07-A** Run documented build and type checks, review the exact artifact, execute applicable cases and rehearse the approved transition and rollback on a protected copy. Compare legacy paths, booking parameters, domain handling and privacy after each switch. Record which checks need repetition immediately after an authorized release.
- **R06.07-B** Stop release if any required check fails, remains blocked or lacks approval. Simulate a broken destination and restore the approved prior artifact and settings while preserving current emergency stops under R06.05-B. Obtain explicit authorization before production changes, including DNS and rollback.

### R06.08 Maintain the released scope

**Core · Priority Critical · Phase 10–11** · D01 D08 D19 · Review + Rehearse

**Needs** — Named maintainers and owner-approved review cadence.

- **R06.08-A** Before release assign recurring checks for links, content, terms, security updates, access, costs and restore readiness. Walk through a provider change, rerun affected case IDs and record sanitized results against a revision.
- **R06.08-B** An overdue mandatory review, incompatible update or failed restore has a responsible owner and documented containment. Withhold affected changes, preserve a working fallback and require retesting.

### R06.09 Protect private application operations

**Conditional · Priority Critical · Phase 2–9** · D04 D09 D11 · Sandbox + Output

**Needs** — Any private endpoint, identity and storage review, D16 D18 and D14 if needed.

- **R06.09-A** With synthetic identities check authorization per operation and record, secure session lifecycle, input validation, request limits, request forgery protection and private cache exclusions. Reauthenticate for sensitive actions. Audit actor, action, reason and outcome with minimal identifiers.
- **R06.09-B** Anonymous, cross-account, expired, revoked and insufficiently privileged requests return no private data and cause no change, including search, bulk actions and exports. Stop writes if authority cannot be verified.

## R07 Commerce and benefits

Separate an issuer’s monetary balance from rights to services or visits. Protect recipient information and redeemable codes. External directories, links and partner channels require separate checks.

### R07.01 Offer eligible digital purchases to guests

**Later · Priority High · Phase 6** · D06 D21 · Devices + Sandbox

**Needs** — R05.01–R05.03, approved catalog and tax treatment.

- **R07.01-A** As a guest, find eligible items, edit the cart, review totals and complete checkout without a GCR login. Repeat with customer accounts, registration and dashboards disabled, unavailable or unfinished, individually and together. In each case the confirmation matches the verified order. Offer optional account creation after purchase only when approved, enabled and working.
- **R07.01-B** Enable and disable items, categories and the store independently. Recheck stale carts and direct links. Block disabled or incompatible combinations, preserve prior order history and explain remaining options. No online physical orders, shipping or pickup in the initial storefront.

### R07.02 Sell the promised kind of gift

**Conditional · Priority High · Phase 6** · D06 D07 · Review + Sandbox

**Needs** — Future commerce approval, issuer support for the selected items, recipient terms and permitted redemption routes, D16 D18.

- **R07.02-A** Before appointment intake, let the purchaser convert one eligible service or a supported combination of selected cart items into one digital gift certificate. Verify the selection and total. Disclose the exact entitlement, issuer restrictions, redemption terms, recipient intake, eligibility and appointment approval requirements before payment and on the certificate. The recipient completes applicable intake under R04.07 when seeking care. The purchaser never answers on the recipient’s behalf.
- **R07.02-B** Reject unsupported combinations, invalid amounts and ambiguous entitlements before charging. Never substitute a preset or custom monetary balance for promised services. No gift guarantees a reservation or clinical clearance. If conversion is unavailable, preserve the cart and any supported issuer options. Verify each supported certificate under R07.03.

### R07.03 Issue, deliver and redeem value once

**Conditional · Priority High · Phase 6** · D06 · Sandbox

**Needs** — R07.02, issuer ledger, fraud controls and verified delivery permissions.

- **R07.03-A** After verified payment issue once. Test personalized scheduled delivery, a protected link or QR code and partial use against the issuer. Each valid redemption reduces the correct balance or remaining service count once.
- **R07.03-B** Simultaneous reuse, invalid codes, delivery retries and unauthorized balance queries create no extra value or disclosure. Limit attempts, reconcile failures at the issuer and avoid two spendable copies.

### R07.04 Apply promotions and prepaid bundles fairly

**Conditional · Priority High · Phase 6–7** · D06 D09 · Sandbox + Review

**Needs** — Approved eligibility, dates, time zone, limits, stacking and reversal rules.

- **R07.04-A** Compare a valid coupon, quantity discount and prepaid bundle against approved totals at checkout. A manual handout redemption can be recorded once against the sale and reconciled after a void.
- **R07.04-B** Test start and end boundaries, invalid quantities, ineligible items, exhausted limits and concurrent attempts. Revalidate on the server or authorized provider. Reject invalid discounts before collection.

### R07.05 Preserve memberships without adding a billing program

**Deferred · Priority High · Unscheduled** · D06 D07 · Review + Rehearse

**Needs** — R04.02 now, separate approval, issuer permission and terms for new billing, D16.

- **R07.05-A** Confirm existing provider renewal, cancellation, failed billing, credit and redemption support remains reachable. No new GCR membership, subscription enrollment or recurring debit is enabled.
- **R07.05-B** Walk through suspension and a renewal dispute. Preserve existing rights, check issuer status and avoid duplicate renewal or credit. Defer any new plan until explicit consent and exit rules are approved.

## R08 Contact and communications

Preserve business identity and separation from personal channels. Restrict message history, delivery evidence and consents by purpose, role and retention period.

### R08.01 Let visitors reach the business directly

**Core · Priority High · Phase 4–5** · D03 D07 · Devices + Output

**Needs** — Approved public contact fields and support fallback.

- **R08.01-A** Compare every displayed number and email action with the approved business identity. Inspect phone, email and approved social destinations using isolated handlers. Label external handoffs. Include a readable alternative to each action.
- **R08.01-B** With no handler or booking provider available, customers can copy approved contact details. Never prefill personal or visit information, request device messages or imply that a message was delivered.

### R08.02 Send one appropriate notice per event

**Later · Priority High · Phase 5** · D07 D09 · Sandbox + Review

**Needs** — Approved sender, timing, consent, preference and delivery rules, D16 D18.

- **R08.02-A** Assign one sender for each confirmation, reminder, intake notice, receipt, follow-up and neutral review request. Simulate booking, rescheduling, cancellation and an opt-out. Compare actual recipients, timing and count with the approved event list.
- **R08.02-B** Suppress stale, duplicate and disallowed messages, including on retry. Route delivery failures for staff review. Keep sensitive details out of previews. A canceled visit cannot trigger an attendance follow-up.

### R08.03 Keep promotions under business-owner control

**Conditional · Priority High · Phase 5–7** · D09 D19 · Sandbox + Review

**Needs** — Channel permission, campaign terms and consent evidence, D16.

- **R08.03-A** Preview the exact audience, channel, copy and schedule. Only a business-owner-approved version can send. Recheck eligibility, opt-outs and cancellation at dispatch. Keep restricted approval and delivery records.
- **R08.03-B** Change the audience or copy, revoke consent, cancel the campaign or retry delivery. Require fresh approval for changes and suppress ineligible or duplicate sends, including birthday offers. No autonomous marketing.

### R08.04 Keep replies on the right channel

**Conditional · Priority High · Phase 7–8** · D07 D09 D19 · Sandbox + Devices

**Needs** — Approved business-only access to email, SMS or provider messages, D16 D18.

- **R08.04-A** For each supported channel find a synthetic thread, check its sender and use an editable template. A reply reaches the verified recipient once from the approved business identity through the original channel.
- **R08.04-B** Block the integrated reply if account separation, number retention or permissions are unproven, the recipient is ambiguous or the connection has expired. Use the original authorized tool. Never import personal messages or silently switch channels.

## R09 Records and business management

Use only approved fields, scopes and export destinations. Avoid joining service, customer and financial history unless necessary and authorized. Use aggregate reporting where possible.

### R09.01 Organize customer records without merging strangers

**Later · Priority High · Phase 7** · D06 D07 D09 · Sandbox + Review

**Needs** — Authority per field, access roles and approved categories, D16.

- **R09.01-A** Find and edit a synthetic customer using the approved source. Compare internal new, returning, frequent and deposit-required flags against owner rules. Only entitled staff see them. Guests remain eligible for permitted flows.
- **R09.01-B** Two people sharing a name, number or email remain distinct. Flag possible duplicates for verified review. Never overwrite provider records or treat a marketing category as proof of a prior appointment.

### R09.02 Correct records and respect retention limits

**Later · Priority High · Phase 7** · D09 D11 · Review + Rehearse

**Needs** — Verified requests, retention schedule, provider deletion effects and D16 D17.

- **R09.02-A** Trace a verified correction, export and deletion request through each authority, queue and restore process. For sensitive contact changes verify the requester and new destination, alert an established channel and retain only time-limited change evidence.
- **R09.02-B** An impersonation attempt changes nothing. When a deletion would erase required history or future bookings, hold for authorized review. Document retained exceptions and remaining provider actions without promising erasure everywhere.

### R09.03 Know actual stock and its condition

**Later · Priority High · Phase 7** · D06 D09 · Sandbox + Review

**Needs** — Opening count, units, cost basis and approved stock categories, D16.

- **R09.03-A** Enter a receipt, correction and physical count with units, cost, timestamp, reason and applicable lot and expiry. Recalculate ending quantity from movement history. Retiring an item preserves history.
- **R09.03-B** Reject inconsistent units and duplicate receipts. Flag expired stock and discrepancies. Separate ordinary supplies, merchandise and digital obligations. Keep regulated items in approved procedures unless specialist review clears tracking.

### R09.04 Estimate consumption without corrupting counts

**Conditional · Priority High · Phase 7** · D07 D09 · Sandbox

**Needs** — R09.03, verified completion events and service-duration rules.

- **R09.04-A** Compare two configured durations with expected usage. Each completed visit creates one estimated movement per applicable item. Mark estimated stock separately from the last physical count and reconcile the variance at recount.
- **R09.04-B** Cancellation, duplicate completion or a missing rule adds no usage. Flag missing inputs and reconcile reversals once. Never present an estimate as clinical verification or silently overwrite an actual count.

### R09.05 Plan resupply while keeping purchases manual

**Conditional · Priority High · Phase 7** · D09 D19 · Sandbox + Devices

**Needs** — R09.03, approved reorder levels, usage history and supplier list.

- **R09.05-A** Cross a configured low-stock or expiry boundary. Compare alerts, remaining stock, predicted depletion and restock need with a worked example. Edit an approved supplier link and review prior purchases.
- **R09.05-B** With insufficient history show that no forecast is available. Reject unsafe links. A valid shortcut opens only when selected and never orders, submits quantities or transmits customer data.

### R09.06 Reconcile income and expenses once

**Later · Priority High · Phase 7** · D06 D09 · Review + Sandbox

**Needs** — Approved ledger fields, sources, matching and accounting rules, D16.

- **R09.06-A** Reconcile a manual sale or expense, independent tender, provider sale, payout, fee, refund and tax against a worked example. Distinguish gross receipts, costs and net proceeds. Record business mileage manually without device tracking.
- **R09.06-B** Import the same sale twice and match a payout containing that sale. Count revenue once. Flag unmatched amounts and incomplete costs for review. Never label estimates as filed accounts or tax advice.

### R09.07 Explain performance and uncertainty

**Later · Priority High · Phase 7** · D07 D09 · Review + Sandbox

**Needs** — R09.06, approved definitions, reporting time zone and permitted data.

- **R09.07-A** Set a default period. Compare daily, weekly, monthly, quarterly and annual views with a known sample. Check utilization, cancellations, no-shows, acquisition, retention, rebooking, referrals and campaign results. Show formulas, sources and period comparisons.
- **R09.07-B** For service margins test revenue less supplies, fees and allocated time and operating costs. Separate gross and net estimates and revenue and expense forecasts from actuals. Missing data or zero denominators show limitations without invented results.

### R09.08 Support professional reporting and portability

**Later · Priority High · Phase 7** · D09 D19 · Output + Rehearse

**Needs** — Approved recipients, export fields, formats and retention, D16 D17.

- **R09.08-A** Reopen a scoped CSV and any approved workbook, PDF or structured export. Compare row counts, dates, units, totals, filters and readable labels against the report and the accountant’s sample format.
- **R09.08-B** Exclude unauthorized fields. Open an export containing formula-like text and verify it stays inert. A truncated or stale export is flagged and cannot be marked reconciled. Keep financial records and extracts outside public storage.

## R10 Search and discovery

Search tools receive public facts only. Do not expose drafts, customer records, private locations or sensitive paths through search, analytics or structured markup.

### R10.01 Publish accurate search results

**Core · Priority High · Phase 4** · D03 D05 · Output + Review

**Needs** — Public domain, route list and approved local facts.

- **R10.01-A** Inspect each indexable page for a distinct descriptive title, description, language, semantic heading and canonical destination. Match the sitemap and any local business markup to approved public URLs and visible facts.
- **R10.01-B** No withheld address, draft, duplicate alternate URL, private page or test host appears in discovery output. Direct access to restricted routes still requires authorization regardless of crawler instructions.

### R10.02 Protect inbound links and service anchors

**Core · Priority High · Phase 4–10** · D03 D05 D12 · Output + Devices

**Needs** — Legacy route map, approved replacements and hosting behavior, D18.

- **R10.02-A** Follow `/`, `index.html`, `about.html`, `services.html`, `contact.html` and `credits.html` in a preview. Check `#functional`, `#prenatal-postpartum`, `#iv` and `#combo` on the service route by direct entry and navigation.
- **R10.02-B** Catch missing assets, case mismatches, chains, loops and fragment loss. Each moved route reaches its approved equivalent without an intermediate redirect chain. A bad mapping blocks transition.

### R10.03 Maintain local discovery with existing tools

**Conditional · Priority High · Phase 4–11** · D05 D19 · Review

**Needs** — Verified business listing and Search Console access, D16 D18.

- **R10.03-A** Compare proposed listing, service coverage, search property, canonical site and sitemap with approved facts. Record who can verify ownership, submit changes and review indexing issues.
- **R10.03-B** Unverified ownership or conflicting location data blocks submission. Route corrections to the business owner. Never publish a private address for visibility or promise rankings.

### R10.04 Measure discovery without tracking sensitive visits

**Conditional · Priority High · Phase 4–7** · D05 D19 · Output + Review

**Needs** — Approved aggregate events, provider and permission model, D16.

- **R10.04-A** Compare synthetic public visits and booking clicks with permitted aggregate counts. Label handoffs separately from verified conversions. Inspect transmitted fields, destinations and retention against the approved list.
- **R10.04-B** Disable measurement, withhold required consent or open a sensitive route. No tracking requests or identifiers result. Reject event payloads with personal, service or payment detail and keep site tasks available.

## R11 Owner workspace

Verify permissions at the server for every administrative operation. Limit cached data on shared devices. Keep logs attributable without recording sensitive payloads.

### R11.01 Protect every administrative action

**Later · Priority High · Phase 8** · D09 · Sandbox + Rehearse

**Needs** — R06.09, role and recovery review, D18 and D14 if needed.

- **R11.01-A** Evaluate separate identities with MFA and equivalent approved rights in one shared workspace. Trace each read, edit, export and emergency action to the acting person. Verify individual recovery, session expiry and removal without disrupting other authorized access.
- **R11.01-B** Attempt direct requests as an unauthorized or removed actor. Deny access and changes. A lost device or failed recovery cannot bypass MFA or restore revoked sessions. Retain approved provider tools if accountability is unproven.

### R11.02 Make routine administration usable on the go

**Later · Priority High · Phase 8** · D08 D09 · Devices + Sandbox

**Needs** — R11.01, owner task list and preferences.

- **R11.02-A** On each device complete the owner’s routine tasks without code. Rearrange and restore the layout, search permitted records, check last sync and skip onboarding or contextual help. Test keyboard and touch access to every action.
- **R11.02-B** With empty results, loading, lost connection or partial provider data, label the state, hide restricted results and stop dependent writes. If an installable web app is proposed, repeat the same tasks installed and in a browser. Declining installation cannot limit browser access. No private offline cache or queued offline booking or charge.

### R11.03 Edit content without unintended publication

**Later · Priority High · Phase 8** · D02 D04 D09 · Devices + Rehearse

**Needs** — R11.01, authorized fields, revision history and R06.07.

- **R11.03-A** Edit text, imagery, services, prices, hours, contacts and a temporary announcement in a draft. Preview affected pages privately at each layout, compare revisions and restore an earlier version as a draft. Publication requires separate release authority.
- **R11.03-B** Concurrent edits, invalid media, unsafe markup or missing permission cannot silently overwrite a revision or publish. Recheck rights and withheld fields on restore. Keep the last approved public version.

### R11.04 Prioritize reminders and critical alerts

**Later · Priority High · Phase 8** · D08 D09 · Devices + Sandbox

**Needs** — R11.01, event owners and approved channels.

- **R11.04-A** Create, edit and dismiss a task. Compare the notification center and optional weekly summary with source events. Test alternate frequencies, per-channel settings and quiet hours. Urgent issues stay visible under the approved escalation policy.
- **R11.04-B** Deny push access, repeat an event and simulate delivery failure. Keep a single actionable item, surface failure and offer the approved fallback without leaking details to lock screens or generating duplicate alerts.

### R11.05 Keep workflow automation under human control

**Conditional · Priority High · Phase 7–8** · D09 D19 · Sandbox + Rehearse

**Needs** — Approved trigger, scope, responsible operator and stop rules.

- **R11.05-A** For each justified workflow enable only the selected rule. Verify its trigger, actor, reason, outcome, retry state and sanitized errors. Turning it off blocks scheduled and newly triggered actions before dispatch.
- **R11.05-B** Simulate delayed events, partial failure and retries. Reconcile completed actions once, stop unsafe retries and expose manual recovery. No campaign approval, payment permission or purchasing authority follows from automation.

### R11.06 Suspend features and reopen safely

**Conditional · Priority High · Phase 8–10** · D02 D05 D09 D21 · Rehearse + Sandbox

**Needs** — R03.09, R03.10, R11.01, authorized operator, cache, provider and transaction procedures.

- **R11.06-A** In the owner workspace, preview dependencies and provider limits before a change. Verify operator, scope, confirmation and audit record. Suspend one page, booking, checkout, promotion or integration at a time. Unaffected functions stay available. Master suspension returns an approved maintenance view on every public entry while authorized administrators retain access.
- **R11.06-B** Check cached routes, direct requests, queued work, outstanding links and in-flight payments. Stop affected writes even if control state is missing. Check external links and directories separately. Preserve reconciliation and reopen in approved stages. Keep uncertain routes closed.

## R12 Long-term booking options

Review [migration constraints](MASSAGEBOOK_INTEGRATION.md#fallback-future-validation-and-migration). Require approved transfer scope and continuity for data that stays with the original provider.

### R12.01 Evaluate unified booking without disrupting care

**Conditional · Priority Long-term · Phase 5 and later** · D07 D19 · Review + Rehearse

**Needs** — Applicable R04 cases, provider permissions, portability and D16 D17 D18.

- **R12.01-A** Compare supported service links, embedded scheduling, hybrid and native alternatives on availability, attribution, discovery, access, costs, approvals, exports and recovery. Rehearse migration on synthetic records with one writable authority and reconciled counts.
- **R12.01-B** Missing write access, conflicting slots, lost benefits or incomplete transfer blocks switching. Prove rollback without duplicate communications or debits. Keep the direct route and assume no transfer of forms, accounts or payment methods.

## R13 Future self-service and optional tools

Use minimal verified references. Never grant a customer, agent or accounting tool access to unrelated history. New processing requires a separate review.

### R13.01 Let customers claim only their own history

**Conditional · Priority Future · Phase 7 or later** · D07 D09 · Sandbox + Devices

**Needs** — R06.09, R09.02, identity, recovery and provider access, D16 D18 and D14 if needed.

- **R13.01-A** A guest can decline registration or verify a destination and redeem a single-use invitation. Require consent and proof of control of both identities before linking. Verify only the correct party can see permitted appointments, purchases, gifts and invoices. Test profile changes, optional customer MFA, verified recovery, unlinking and closure.
- **R13.01-B** Expired, replayed or forwarded claims, an email match, receipt or gift code alone cannot grant history. Keep buyer and recipient histories separate. Revoke old sessions on recovery. Unlinking must preserve outstanding obligations.

### R13.02 Evaluate specialist tools only for a justified need

**Deferred · Priority Future · Unscheduled** · D11 D19 · Review

**Needs** — R09.08, professional input and separate data approval, D16.

- **R13.02-A** For accounting integrations and any proposed accounting AI or agent, compare a synthetic task against existing exports. Document accuracy, cost, permissions, human checks, data handling, exit and measurable benefit before seeking approval.
- **R13.02-B** An unexplained discrepancy, unapproved disclosure or missing human oversight ends the trial proposal. Continue manual reconciliation with professional review. No automatic filing, posting or financial authority.

### R13.03 Keep optional growth features off

**Deferred · Priority Future · Unscheduled** · D09 D19 · Review + Output

**Needs** — Separate scope, funding and owner rules.

- **R13.03-A** Inspect navigation, direct routes and scheduled jobs. Loyalty, points, automated referrals and business goal tools remain unavailable. Historical referral reporting grants no reward or enrollment.
- **R13.03-B** Sample purchases, referrals and repeat visits cannot credit points, trigger campaigns or create obligations through a hidden control. Require a separate proposal and acceptance cases before enabling any program.

## R14 Exclusions

Apply the same restrictions to third-party components, emergency workflows and proposed integrations.

### R14.01 Exclude chatbots and custom medical records

**Excluded · All phases** · D11 · Review + Output

**Needs** — Every release and third-party change.

- **R14.01-A** Inspect content, dependencies, request destinations, forms, storage and administrative tools. No AI chatbot loads and no GCR route solicits or stores medical histories, clinical notes, signatures for care or intake answers.
- **R14.01-B** An unavailable intake service or unanswered inquiry never enables a substitute questionnaire, assistant or free-text medical collection. Offer approved human contact or defer to the approved care system.
