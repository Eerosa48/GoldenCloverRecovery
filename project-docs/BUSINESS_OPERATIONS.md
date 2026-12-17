# Business operations and workflows

Phase 1 · Step 1.4 assessment on 2026-12-14 · Step 1.5 baseline on 2026-12-15 · Step 1.9 reconciliation on 2026-12-16 · [Project status](PROJECT_STATUS.md)

The project owner and ChatGPT assessed seven areas of business operations in Step 1.4. The business owner clarified the current systems, subscriptions and workflows in Step 1.5. **No feature, provider change, architecture or release scope was approved in either step.** The [decision log](DECISIONS.md), [requirements](REQUIREMENTS.md) and [security safeguards](SECURITY.md) still govern the project.

**How to read this assessment.** Confirmed practices come from the owner. Reported practices and open questions need verification. Owner goals describe desired behavior, including any conditions the owner considers essential. Options, deferrals and exclusions are identified separately. ChatGPT's recommendation on administrator identities appears in section G. No provider settings, private records or live transactions were inspected.

Across all seven areas, the owner wants one cohesive Golden Clover Recovery experience and straightforward mobile administration. Prefer existing provider functions, systems that can exchange and export data, and modular features that can be maintained and switched on or off independently. Avoid duplicate records and add automation or external dependencies only where justified.

## Existing systems, subscriptions and cost baseline

The following reflects the business owner's account as of 2026-12-16. It identifies the types of costs already associated with operations. Exact charges, billing records and private account details stay outside Git.

| System or expense | Current use | Cost baseline |
|---|---|---|
| MassageBook Practice | Central appointment management, intake forms and most advance payments | Existing paid plan. The [Step 1.6 assessment](MASSAGEBOOK_INTEGRATION.md) separates published website integration features from settings and fees requiring verification. |
| Square | Primarily card processing and management of the existing domain registration | The owner reports no paid Square software subscription. Transaction processing fees apply. Account for domain renewal separately. |
| Website hosting | GitHub Pages publishes the existing site, as recorded in the [architecture](ARCHITECTURE.md). | Domain registration and hosting are separate. No change to either is planned in this assessment. |
| Google services | Google Calendar is the preferred secondary view. Reliable synchronization with MassageBook remains unverified. | No paid Google subscription. |
| Accounting | Manual recordkeeping described in section F | No paid accounting software subscription. |
| Advertising and other software | No paid advertising services, other professional software subscriptions or reusable personal software licenses identified | No additional plan or license to rely on when evaluating options. |

The [free-first policy](PROJECT_OVERVIEW.md) applies to development and ongoing operations. Track any proposed additional expense separately from existing subscriptions, renewals and per-transaction fees. The $0 target covers **additional fixed monthly website infrastructure**. It does not estimate total business spending.

## A. Business information and services

**Confirmed today.** The owner confirmed the accuracy of the published business information in the [content inventory](CONTENT_INVENTORY.md). All four categories remain active — Functional Massage, Prenatal / Postpartum Massage, IV Hydration Therapy and Ultimate Recovery Combo. The business has one practitioner and no employees. The owner's spouse provides technical and website support. Mobile IV service is available. **Mobile massage remains unconfirmed.**

**Step 1.9 · Owner report.** MassageBook carries the current services, including functional and prenatal/postpartum massage, IV and massage combinations, IV add-ons, scalp massage and head/neck/jaw focus. The [public menu check](MASSAGEBOOK_INTEGRATION.md#public-menu-check) distinguishes visible offers from add-ons and private setup. Only IV options appeared under travel.

**Owner goals**

- Let an administrator maintain services, categories, locations, prices, appointment lengths and availability independently. Allow packages and add-ons as the catalog changes.
- Let the business choose whether to publish prices and durations. Keep genuinely private information out of public files, page data and downloads, even when a field is hidden on screen.

**Possible expansion.** The business may add services, open additional locations, establish a dedicated facility or bring in other practitioners. No expansion schedule or staffing change is assumed.

**Still open.** Is massage available by special arrangement off-site? Which details should be public, and where should customers see eligibility and policies? Confirmation of business facts leaves the separate reviews of health claims, professional wording and [asset permissions](ASSET_INVENTORY.md) outstanding.

## B. Appointments and scheduling

**Confirmed today.** Customers may first make contact through MassageBook, phone, SMS, email or in person. The owner manages **all bookings in MassageBook**, regardless of how the customer first got in touch. **All intake forms are handled exclusively through MassageBook.** Availability changes periodically. The [website audit](WEBSITE_AUDIT.md) found that all 12 booking links lead to one MassageBook service list.

**Current operation · Owner report, 2026-12-16.** Online bookings confirm automatically with no reported distinction between new and returning customers. This supersedes the earlier belief that requests awaited approval. Appointment reminders are automatic. The business owner sends intake forms manually through MassageBook and personally verifies completion. MassageBook controls availability and appointments.

**Still unverified.** Selective approval by client and channel, exact form and reminder settings, calendar integration settings and possible social media inquiries. See [provider options and safeguards](MASSAGEBOOK_INTEGRATION.md#operational-options). No permission to access or copy forms follows from the current practice.

### Owner goals for an appointment

| Stage | Desired handling |
|---|---|
| Request | Support guests and a faster path for returning customers. Prefer booking within the website where MassageBook integration permits it. Preserve the visibility and new customers that MassageBook brings. |
| Check availability | Keep MassageBook authoritative initially. Prevent duplicate appointments and scheduling conflicts across channels. Support flexible hours and exceptions. Verify appointment times, time zones and each synchronization direction before relying on a separate business calendar. |
| Check mobile visits | Check the service area, customer location, surrounding appointments, travel, setup and buffers. Start with configurable geographic limits and time buffers if feasible. More advanced travel-time calculations are a possible later enhancement. |
| Set deposit terms | Allow configurable deposits for new customers or individually designated customers, with appropriate administrator overrides of deposit policy. |
| Review and confirm | **Every guest or new-account booking requires administrative approval before confirmation, even when prepaid.** A deposit or payment alone cannot confirm the appointment. |
| Prepare for the visit | Standardize applicable intake and consent, including for guests. Keep sensitive medical information in appropriately approved systems. Custom medical records are excluded. |
| Manage changes | Make confirmations, reminders, cancellations and rescheduling configurable. Keep the authoritative schedule accurate when appointments change. |

**Still open.** Can the provider enforce pending approval across channels, prevent competing requests from taking the same time and support the desired website experience? What happens to a deposit or prepayment if a request is declined, moved or cancelled? Which calendar details can safely be shared? The existing MassageBook path remains in place under D07 and R04.

## C. Payments and checkout

**Confirmed today**

- The owner reports Stripe processing through MassageBook and Square for independent card transactions. Relatively few customers pay in advance, generally through MassageBook. No deposits are currently taken. Some clients have saved methods there. Late cancellations may incur a fee under the applicable policy. The collection process, automatic charging and no-show rules remain unverified.
- The owner prefers Square for card payments because of its convenience, tap-to-pay capability and her experience with transfer times. The business also accepts cash, Venmo and Zelle.

**Reported or unverified.** The owner has a Square reader. Earlier reports mentioned accepting cards directly on an iPhone and using Apple Pay. PayPal use is unconfirmed and Google Pay is believed to be unused. Verify how payments are reconciled, which processor handles MassageBook transactions and whether any other system may use a saved method.

**Step 1.7 review.** The [Square assessment](SQUARE_INTEGRATION.md) separates supported payment routes from the owner's settings. Check [service eligibility](SQUARE_INTEGRATION.md#service-eligibility-and-privacy) privately before relying on remote collection for IV or combined services. The [MassageBook supplement](MASSAGEBOOK_INTEGRATION.md#square-interoperability-supplement) covers contactless checkout, the effect of gift purchases on new-client rules and the risk of duplicating gift balances. The [six operational answers](MASSAGEBOOK_INTEGRATION.md#owner-verification-checklist) leave account settings and permissions unverified.

**Owner goals**

- Accept payments before or after visits, including payment in advance when booking. Support invoices, payment requests, deposits, outstanding balances and optional tips at checkout or after the appointment.
- Prefer one branded checkout for eligible services, deposits, packages, invoices and gifts. Offer optional saved methods only through approved payment-provider functions. Custom systems must never collect or store raw card details.
- Allow authorized administrators to configure cancellation policies and applicable fees, review exceptions and decide whether to charge. Disclose terms to customers before booking. Verify authorization for each use of a saved payment method.
- Allow configurable promotions, coupons, discounts and bundle pricing. Enforce eligibility, dates and usage limits securely. Retain the existing requirement for server-side validation of prices, totals and payment results before fulfillment.
- Provide branded receipts, invoices, confirmations and related messages that can be reconciled with provider records. Support mobile financial administration and applicable tax calculation and reporting, subject to professional and provider verification.
- Support digital gift cards and service certificates with the distinctions in section E.

**Initial limits.** Independent payments could be recorded and reconciled manually. Individual integrations are optional. Handle refunds and returns case by case where appropriate. A comprehensive automated returns or refund system is outside the initial request.

**Still open.** Which combinations of payments, deposits, invoices, tips, discounts and gifts can be processed and reconciled reliably? How would failed or repeated payments, reversals and partial balances be handled? Fees, tax treatment, provider permissions and sandbox verification remain outstanding.

## D. Customer management and communications

**Confirmed today.** The business has used the same public mobile number for approximately four years. Carrier and account details stay private.

**Owner preference.** Retain the established number as a dedicated business line. Prioritize continuity of the number, existing business email and sender identity in future integrations wherever feasible. The owner also wants better organized customer records.

**Needs investigation.** Direct SMS automation and message synchronization through the current number are unverified. Check whether the number can be retained, how replies would work and how to restrict access to authorized business messages. Current record locations, sharing and consent tracking also need confirmation.

### Owner goals for accounts and communication

- Let guests book and purchase. Require applicable intake for guest appointments. Keep eligible guest checkout independent of customer accounts and dashboards. Offer registration after a guest interaction only when approved, enabled and available. See [R07.01](REQUIREMENTS.md#r0701-offer-eligible-digital-purchases-to-guests).
- Support account creation, editing and deletion requests. Show customers their appointments, purchases, gift cards, invoices and appropriate account details in a dashboard.
- Verify sensitive contact changes and allow administrative review. Preserve enough change history for accountability while restricting access and observing applicable retention and deletion requirements. Support privacy requests and applicable deletion workflows.
- Let the business classify customers internally as new, returning, frequent or deposit-required. **Keep loyalty rewards, referral programs and points disabled initially.**
- Explore one searchable inbox for email, SMS and MassageBook messages. Send replies through the original channel. Include templates, notifications, message histories and administrative controls. Support external reviews where permitted.

### Owner goals for outgoing messages

| Message type | Desired controls |
|---|---|
| Transactional and follow-up | Configure confirmations, reminders, follow-ups, review requests and other appropriate automated messages. Respect channel preferences, opt-ins and opt-outs. Review the purpose and consent needed for each message. |
| Promotional, including birthdays | Require explicit business-owner authorization and applicable recipient consent. Allow authorized scheduling with recipient and message previews, consent checks, delivery records and a way to cancel. Autonomous promotional campaigns are excluded. |

**Still open.** Can providers support search and replies from the correct sender on each channel? How would guests be linked to verified accounts, and how would consent changes, deletion requests and access restrictions carry across histories, exports and backups? Sensitive information must stay out of unapproved channels. AI chatbots remain excluded.

## E. Products, gift cards and inventory

**Confirmed today.** The business sells no physical products and has no established inventory tracking system. Supplier purchases are made manually outside the website.

**Owner report · Existing offers.** MassageBook already offers gift certificates and memberships. The business does not currently offer separate prepaid multi-session packages. Promotional handouts are managed manually with expiration dates and usage restrictions. Preserve existing redemptions, credits and support for cancellations or billing issues when evaluating changes.

### Owner goals for gifts and packages

| Stage | Desired handling |
|---|---|
| Choose | Offer monetary digital gift cards in preset or custom amounts, single-service certificates and custom multi-service gift packages. Subject to commerce approval and issuer support, let the buyer convert eligible cart selections into one digital gift certificate before appointment intake under [R07.02](REQUIREMENTS.md#r0702-sell-the-promised-kind-of-gift). Support configurable prepaid packages, bundle prices and quantity discounts. |
| Purchase | Purchasers, including guests, do not complete intake on a recipient's behalf. Disclose recipient intake and appointment approval requirements before purchase and on the certificate. **A gift guarantees neither an appointment nor clinical eligibility.** |
| Deliver | Allow personal messages, scheduled delivery, redemption links, QR codes and optional account linking. |
| Redeem | Maintain secure records of issuance, remaining money, service entitlements and redemption. Prevent duplicate or unauthorized use. Track gift balances and rights to services separately from physical stock. |

### Proposed workflow for supplies and merchandise

- The owner would continue to order externally. When supplies arrive, the owner would manually record the items received and update stock quantities.
- Track quantities, units, adjustments, costs, expiration dates and inventory history for internal supplies and any future in-person merchandise. Support lot and expiration tracking as applicable after clinical and regulatory review.
- Estimate usage by service and duration. Where appropriate, deduct the estimate after a completed appointment. Allow manual corrections and reconciliation with physical counts. Estimates cannot replace actual stock verification or required clinical inventory procedures.
- Show estimated remaining stock, usage trends, depletion dates and restocking needs. Maintain editable supplier details, purchasing links and purchase history.
- Allow independent activation and deactivation of products, categories and the storefront. Retain appropriate history for inactive items and supplies.

**Future possibilities.** Physical merchandise and physical gift cards may eventually be sold in person. Downloadable digital products are another option. New GCR subscriptions and custom memberships remain disabled and deferred.

**Initial exclusions.** No online physical product orders, shipping, online orders for local pickup or direct ordering integrations with Amazon or specialist suppliers.

**Still open.** Which provider can distinguish monetary balances from service entitlements, including partial redemption and reversals? Which inventory records require actual quantities, lot details or other controls? Verify the rules, costs, export options and responsibilities before choosing any system.

## F. Accounting and business analytics

**Confirmed today.** The owner primarily gathers financial information manually from MassageBook and Square and records it in Notes. Any secondary use of spreadsheets or other tools remains unconfirmed.

**Owner preference.** Reports should work with professional accounting processes. Replacing comprehensive accounting software is outside the assessment's scope.

**Owner goals**

- Offer configurable daily, weekly, monthly, quarterly and annual reporting, user-selected default views, customizable dashboards, accessible reports and global administrative search.
- Allow manual financial entry, particularly during adoption. Reconcile it with imports to avoid double counting. Track revenue, expenses, transactions, payment fees and applicable tax records. Support manual business mileage entries without invasive location tracking.
- Estimate gross and net profitability. For service profitability, consider revenue, duration, supply consumption, processing fees and appropriate operating costs.
- Report appointments, cancellations, no-shows and utilization, plus customer acquisition, retention and rebooking. Measure promotion, referral and coupon performance where data exists. Referral reporting does not activate a referral program.
- Provide privacy-conscious website traffic and conversion reporting. Forecast revenue, expenses and inventory. **Distinguish recorded values from estimates and flag missing information.** Explain terms, calculations, metrics and sources in plain language.
- Offer exports such as CSV, XLSX, PDF and structured data where appropriate. Limit reports, search and exports to authorized information.

**Deferred.** Business goal-setting is deferred. Accounting integration remains a future evaluation under R13.

**Still open.** Which sources are authoritative for each figure? How can imports be matched to manual entries and fees, and what information is missing from profitability estimates? Confirm reporting definitions, appropriate tax records and acceptable formats with the business and its accounting professionals.

## G. Administrative workflows and automation

**Owner preference.** Prioritize iPhone and iPad use while preserving full Windows desktop browser functionality. Evaluate an installable Progressive Web App as an alternative to separate native apps. The owner prefers a single shared administrative account with an identical workspace for each user, configured to the business owner's preferences.

**ChatGPT recommendation for evaluation.** Consider separate administrator identities with equivalent authority and one shared workspace. This could preserve the same day-to-day experience while making it possible to identify who performed an action and revoke access individually. The identity model, permissions and authentication remain unresolved. No shared login or alternative design has been approved.

### Owner goals for everyday operations

| Task | Desired handling |
|---|---|
| Update the site | Make text, images, services, prices, business hours and contact details accessible to edit. Preview before publication. Keep revision history and support appropriate restoration. |
| Stay informed | Centralize notifications with detailed preferences and optional email, SMS and supported device alerts. Limit noise while keeping critical issues visible. Prefer a weekly business summary initially, with adjustable frequency. |
| Manage work | Make administrative tasks and reminders editable and dismissible. Offer optional onboarding and contextual assistance that can be enabled selectively. |
| Automate selectively | Evaluate individually configurable workflows. Record appropriate activity history for manual and automated actions, including actor or automation, reason, outcome and errors. Keep sensitive details out of logs. Marketing authorization still applies. |
| Respond to incidents | Allow separate suspension of features, pages, bookings, checkout, promotions and integrations. Offer a master public-site suspension control that preserves authorized administrator access. Support maintenance mode and temporary announcements. |

**Options to consider.** Quick actions, favorites, recent activity, autosaved drafts, undo where safe, confirmation prompts, bulk actions, system health and synchronization indicators, quiet hours, simplified and advanced views, and business data imports.

**Still open.** What can a suspension control actually stop when pages are cached, providers act independently or transactions are in progress? How would the owner see what is still running, reconcile outstanding activity and resume safely? Device support, notification delivery, access recovery and the scope of restoration need verification.

## Decisions and scope questions for owner review

These tensions remain open. The [approved direction](PROJECT_OVERVIEW.md) and [roadmap](ROADMAP.md) retain their existing priorities.

| Existing guidance | Question raised by the assessment |
|---|---|
| D07, R04 and R12 · Booking continuity | Native booking is a long-term evaluation. Can MassageBook remain authoritative and preserve customer discovery while supporting the requested approvals, deposits and Google Calendar visibility? What fallback is acceptable if it cannot? |
| D06, R05 and R07 · Checkout and storefront | Can the preferred Square experience support the desired gifts and mixed purchases? Does the initial storefront cover only eligible digital offerings and services given the exclusion of online physical sales? |
| R09, R13 and D11 · Reporting and accounts | Which reports fit the existing analytics priority? Customer self-service and accounting integration remain future evaluations. The dashboard and financial requests raise scope questions for a later release decision. |
| D09, R11 and D10 · Administration and cost | Which tasks justify a custom workspace once provider dashboards, access limits, maintenance effort and recurring fees are understood? |
| R06, D14 and D18 · Administrator access | A shared login complicates attribution and individual access removal. How should the shared workspace meet requirements for least privilege, multi-factor authentication, server-side authorization and activity history? |
| D02, D04, D05 and D12 · Publication and emergency controls | How would editing, restoring and suspending public content work with static output, caches and owner-controlled releases? These goals confer no production access or publishing authority. |
| R06, R08, R14 and D16 · Sensitive data | What may be retained, shared or deleted across calendars, intake, communications, analytics and audit histories? The exclusions for custom medical records and AI chatbots continue to apply. |

## Evidence still needed

The [Step 1.8 assessment](ADDITIONAL_CAPABILITIES.md) compares existing tools and future options for sections D–G, including local search visibility, automation and emergency controls. The [Step 1.9 checklist](DATA_SECURITY_PRIVACY.md#owner-questions) consolidates the remaining questions.

The baseline records current use. The [MassageBook assessment](MASSAGEBOOK_INTEGRATION.md) compares published options with the owner's goals. It remains unclear whether the business can require approval for guests and new accounts, including prepaid visits, while preserving direct booking for returning clients across all channels.

- **Business and provider review.** Confirm uncertain practices above, account permissions, supported workflows, synchronization limits, export options and responsibility for each record. Distinguish an advertised feature from one available on the business's plan.
- **Costs and continuity.** Apply the [paid service review](PROJECT_OVERVIEW.md) to potential changes, including processing and messaging fees, support and fallback options if an integration fails.
- **Privacy and professional review.** Under D16, assess data flows, contracts, consent, retention, access, deletion, clinical responsibilities and commerce obligations with appropriate reviewers. Include third-party embeds, notifications and analytics. Keep private evidence outside the public repository.
- **Technical feasibility and recovery.** Check the [architecture assumptions](ARCHITECTURE.md), authentication needs, provider boundaries and portability under D14 and D18. Identify safe ways to verify concurrent bookings, payment retries, gift redemption and suspension using synthetic data and sandbox environments. Under D17, confirm independent backups, export coverage, recovery targets and restore testing. Repository visibility remains a separate D15 decision after safe migration.

Keep MassageBook as the single booking calendar under D07. The proposed service links and optional scheduler review do not change current operations or authorize implementation.
