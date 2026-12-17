# Requirements

Initial owner-approved scope and priorities. Detailed acceptance criteria and provider capabilities are to be validated during the audit and architecture phases. Planned capabilities are not claims of existing functionality.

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

## Constraints from the operating baseline

- **R04–R06 and R12.** Preserve [current operations](BUSINESS_OPERATIONS.md) and booking attribution. The owner reports automatic online confirmation, no deposits, Stripe processing through MassageBook and independent Square payments. Keep existing certificates, membership benefits, saved-method permissions and refund routes intact. Verify each processor and service before adding collection. No transfer of forms or payment methods is assumed.
- **R04, R08 and R12.** Evaluate administrative approval **before confirmation** for guests and new customers or accounts, even when prepaid. This future goal differs from reported behavior. Verify selective approval, first-visit identification, hold and refund handling across channels before promising it. Preserve owner verification of required intake.
- **R04, R06 and R12.** Keep MassageBook as the authoritative booking system initially. Before relying on Google Calendar, verify synchronization reliability, controls for each direction and accurate appointment times across time zones. Prevent duplicate appointments, scheduling conflicts and disclosure of personal events.
- **R04–R06.** Support configurable cancellation terms and applicable fees under administrative control. Disclose terms before booking and verify customer authorization before charging a saved method. Automatic charging remains unverified.
- **R06, R07 and R11.** See the [proposed release checks](DATA_SECURITY_PRIVACY.md#release-gates). Existing provider memberships remain distinct from deferred custom subscriptions. No new customer account, data store or administrative authentication choice follows from this assessment.
- **R09.** Inventory tracking is a future capability. Manual entry of newly received supplies and quantity updates is a proposal. There is no established inventory system to assume for migration.
- **All phases.** Apply the [free-first policy and paid service review](PROJECT_OVERVIEW.md). The baseline does not establish provider integration rights or change release priorities.

## Nonfunctional acceptance goals
Responsive desktop and iPhone/iPad layouts; keyboard navigation, sensible focus, contrast, semantic markup and WCAG 2.2 AA as a design/testing target; quick page loads; clear loading/error/empty states; reliable transactions; documented maintenance and recovery; no production secrets or customer data in Git; business-owner usability. Verify critical flows in sandbox before real transactions and obtain owner approval before production release. Manual checks plus build/type validation are the default; targeted automated checks may be proposed for high-risk logic. Dedicated Playwright, Vitest and Lighthouse tooling is deferred.
