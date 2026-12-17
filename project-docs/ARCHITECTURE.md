# Architecture

Phase 2 · Step 2.1 · 2026-12-17 · **Proposal for review** · [Routes](#routes-and-booking) · [Components](#component-responsibilities) · [Features](#feature-controls) · [Design readiness](#decision-timing) · [Core coverage](#core-traceability)

**Approved direction.** [D22](DECISIONS.md#phase-1-closure) sets the [informational scope](REQUIREMENTS.md#release-scope). Use Astro, TypeScript, custom HTML and CSS, centralized tokens, reusable components, GitHub and a free-first Cloudflare target. Preserve MassageBook and independent feature control. The structure, settings, routes and tests below are proposals. D14–D18 remain pending.

**Recommendation.** Generate five complete pages from reviewed public records. The design must let visitors compare services, contact the business and follow the attributed booking link even with scripts blocked and every optional feature off. Content changes require a reviewed rebuild. This keeps the first release independent of an application server, database, account system or live provider feed.

## Current baseline

GitHub Pages serves `main:/docs` at goldencloverrecovery.com. Preserve the [existing site](WEBSITE_AUDIT.md), assets, CNAME, hosting and DNS at the production baseline `fa105eaf6124a3e15d1ec4868d0322f808723562` until separately approved migration. Work on `develop` only. Keep the old site out of new build inputs and outputs.

## Proposed repository layout

Use one application at the repository root. Paths below describe future responsibilities. Create them only when authorized and needed.

| Path | Responsibility |
|---|---|
| `docs/` · `project-docs/` · `scripts/` | Preserve legacy production, shared planning records and existing tooling separately. Exclude all three from the published build. |
| Root | Document Windows setup, build and type checks in `README.md`. Review Astro and TypeScript settings, dependency manifest, lockfile, `.gitignore` and placeholder-only `.env.example`. Keep AGENTS.md and CHANGELOG.md here. |
| `src/pages/` | Thin route files for five pages, `404.astro` and a static `sitemap.xml.ts`. No drafts or helper files here. |
| `src/layouts/` · `src/components/` | One document layout plus shared sections and actions. Keep page-specific composition in the page. |
| `src/content/` · `src/config/` | Public business facts, service records and copy in content. Routes, link destinations and public feature choices in configuration. |
| `src/utilities/` · `src/integrations/` | Pure validation, formatting and selection functions. Isolate provider URL rules and any later approved adapters. Keep credentials and privileged operations outside the public build. |
| `src/styles/` · `src/assets/` | Tokens, base styles and recurring layout rules. Import cleared images for processing and licensed fonts as needed. |
| `public/` · `dist/` | Reserve `public/` for always-public files needing stable names, such as an approved icon. Generate a fresh, ignored `dist/` for each build. Only its reviewed contents are eligible to publish. |

[Astro’s directory rules](https://docs.astro.build/en/basics/project-structure/) copy `public/` unchanged. Keep optional files out of it. Future server endpoints belong in a separately reviewed server boundary determined by D18. Avoid empty scaffolding.

## Routes and booking

| Page file | Preferred path · legacy entry | Responsibility and onward path |
|---|---|---|
| `index.astro` | `/` · `/index.html` | Introduce the business, summarize active categories and link to each Services section. Offer booking and contact. Reviews and notices are optional. |
| `about.astro` | `/about` · `/about.html` | Present approved practitioner information, credentials and imagery. Lead to Services and Contact. |
| `services.astro` | `/services` · `/services.html` | Compare the four categories and eligible offerings. Show approved coverage, prices and durations where permitted. Explain how to choose on MassageBook. |
| `contact.astro` | `/contact` · `/contact.html` | Provide readable phone and email, hours and approved location information. Separate optional directions, map and social links. |
| `credits.astro` | `/credits` · `/credits.html` | List required attributions for assets in use. Reach from the footer and return through shared navigation. |

**URL policy.** Pair [file-based routing](https://docs.astro.build/en/guides/routing/) with `build.format` set to [file output](https://docs.astro.build/en/reference/configuration-reference/#buildformat) for flat HTML files. Prefer one extensionless canonical path per page, with a trailing slash only for Home. [Cloudflare Pages](https://developers.cloudflare.com/pages/configuration/serving-pages/) documents extension removal. Verify actual behavior on the eventual target, including Workers if considered. Use host normalization where sufficient. Add a single permanent redirect only where necessary. If equivalence fails, keep legacy URLs and hold migration.

Keep `#functional`, `#prenatal-postpartum`, `#iv` and `#combo` as stable heading targets independent of display names. For example, opening `/services.html#iv` should land visibly at `/services#iv`. Keep redirect targets fragment-free and test both direct and in-page navigation. Retiring an offer requires an approved substitute or explanation at the old target. Check slash variants, queries, case and encoded asset paths for chains, loops and missing files.

Use the same public route list for links, unique titles and descriptions, production canonicals and the [static sitemap](https://docs.astro.build/en/guides/endpoints/). Include only approved, indexable equivalents. Derive any local business markup from visible facts. Omit preview origins, aliases, withheld fields and errors. Serve a [custom 404](https://docs.astro.build/en/basics/astro-pages/) with HTTP 404, Home and Contact links, no reflected input and no catch-all success response.

**Booking contract.** Preserve the [verified service list](MASSAGEBOOK_INTEGRATION.md#current-integration-baseline) exactly in one destination setting.

```text
https://www.massagebook.com/therapists/GoldenCloverRecovery/services?ncf_source=friendly_url&src=external
```

Map the [twelve original actions](CONTENT_INVENTORY.md) to shared header and footer actions on Home, About, Services and Contact plus four category actions. Check the parsed link at each placement. No service preselection, personal parameters, prefetch, script dependency or GCR login. Identify the external handoff and keep a visible contact alternative before departure. A click proves neither availability nor confirmation. Never create a second appointment if MassageBook is unavailable.

## Content and configuration

**Preferred starting point.** Use small TypeScript modules with explicit types for this short catalog and shared settings. They support explicit references and review in one revision. Keep narrative text alongside its page content. Markdown suits longer stand-alone stories. [Astro content collections](https://docs.astro.build/en/guides/content-collections/) add schema validation and querying if entries multiply or separate files become easier to edit. Avoid a second representation of the same facts.

| Proposed files under `src/` | Fields and relationships |
|---|---|
| `content/business.ts` | Public name, practitioner copy, approved phone, email and social destinations. Stable location IDs link to hours, service areas and separately publishable address fields. |
| `content/services.ts` | Stable category ID, anchor, order, name and summary. Services reference category and location IDs, with description, active status, eligible delivery modes, optional public price and duration, each independently displayed. Never infer mobile availability. |
| `content/pages.ts` and `content/media.ts` | Page ID, introduction, body, metadata and references to approved media, contextual alternatives and credits. Notices have reviewed copy, placement and optional action. |
| `config/routes.ts` and `config/features.ts` | Page ID, path, aliases, navigation label/order, discovery choice, booking destination and permitted external links. Per-environment feature choices reference required fields and dependencies. |

**Build flow.** Select the environment → validate records and permissions for publication → resolve enabled features → pass only permitted fields to pages and discovery outputs → inspect a clean build. Reject duplicate IDs, dangling links, conflicting hours, unsafe URL schemes, changed booking attribution and missing required facts. Omit absent optional values with their labels. Type checks alone cannot establish rights or accuracy. The business owner reviews facts and claims before reuse.

**One edit.** Change approved hours on one location record. The next build updates Contact, all relevant footers and any approved business markup together. Compare the new output with a fixture containing a second unchanged location. Provider listings remain separate and need their own consistency check.

Public Git history is visible even when a field is hidden. Keep private values, permission records and confidential drafts outside the repository. A future authorized editor could submit a validated public snapshot through the same preview and approval process. Keep private drafts, authentication, revision history and rollback on the protected side. Editing permission alone cannot release a build.

## Component responsibilities

Use [Astro components](https://docs.astro.build/en/basics/astro-components/) that produce HTML at build time. Pass the smallest necessary records. Extract a component for repeated behavior, a shared constraint or an independently removable section.

| Owner | Inputs and responsibility | Empty or failed state |
|---|---|---|
| Site layout, header and footer | Page metadata, language, skip link, landmarks, current route, one navigation list for desktop and mobile, shared contact, booking, Credits and required legal text | Keep ordinary links visible. Omit optional groups together. Missing required disclosures block release. |
| Page introduction and hero variant | One main heading, summary, optional image and actions | Text stands alone. Keep unique narrative in its page. |
| Service category and card | Active records, stable targets, eligibility and independently visible details | Drop empty rows and obsolete offers. Preserve useful anchor destinations and direct contact. |
| Booking and contact actions | Validated destination and label, copyable details, optional social links. Use anchors for destinations and buttons for actions with shared visual variants. | No handler needed to read contact details. Never prefill visit information. Reject an invalid booking link. |
| Location section | Approved fields, hours, directions and optional map | Omit disallowed fields and controls. Keep contact usable without any map. |
| Review section and announcement | Separate inputs for review presentation or cleared testimonial, and for a notice with optional link | Remove the entire absent section. Neither controls access to services or booking. |
| Image presentation and credits | Cleared source, dimensions, contextual alternative, optional caption and attribution reference | Keep meaningful text and link names without images. Omit uncleared media and reconcile credits. |

## Feature controls

[D21](DECISIONS.md#2026-12-17--independent-feature-management) applies to optional pages, sections, services, integrations and future administrative tools. Start with one reviewed enabled or disabled setting per independent choice. Use a protected preview with different inputs for unfinished work. Add a maintenance state only where visitors need a notice or support path. Keep these settings together in `features.ts`. No extra framework or commercial flag service is assumed. A future [owner workspace](REQUIREMENTS.md#r11-owner-workspace) could show effective state, affected work and provider exceptions before confirmation.

| Control | Proposed use and limit |
|---|---|
| Build time | Default optional features off. Select modules and public fields once. Omit disabled routes, content, assets and discovery entries. Changes require a rebuild. |
| Deployment time | Match the verified artifact, origin, access policy and release approval to the target. Never promote a preview by simply changing its hostname. A deployment variable cannot retract built content. |
| Runtime | No initial settings API. If immediate changes become necessary, evaluate authorized server checks at entry, execution and job dispatch. Deny affected work if state is unavailable. |
| Emergency | A current feature or site suspension overrides every ordinary setting and rollback. Rehearse withdrawal or a safe static replacement against agreed response needs. If too slow, resolve host controls before relying on them. |
| Provider | Record external links, directories, renewals and provider actions separately as stopped, active or unverified. A website pause has no authority over those systems. |

**Resolve before rendering.** For each choice name its owner, prerequisites, affected outputs and reversal. Show dependent effects before approval. Missing optional choices stay off. Reject invalid required configuration, unknown references, conflicting approvals or dependency cycles. Alert the operator privately. Block the new build or deployment. Retain the working release only while safe. No browser flag, query parameter or stale session can grant access or override consent, privacy, authentication, authorization, payment validation, fraud checks or audit duties.

| Example | Enabling conditions | Off, withdrawn or unavailable |
|---|---|---|
| Location visibility | Business owner clears individual fields per location. | Withhold from all surfaces including metadata, coordinates, directions, media and revealing reviews. A separately approved area may remain. Check the booking destination for conflicts. |
| Directions and Google Maps | Separate permission for each destination and the map. Require a cleared public target. Offer deliberate link selection. An embed also requires privacy review and any required consent. | Text can remain without a map. Suppress unsafe targets. No frame, map hints or proxy calls when off. Keep approved Google or Apple directions independent. |
| MassageBook reviews | Separate permission and terms for a link, cleared quote or optional embed. | No review requests, copied quotes or empty panel. Preserve direct booking even though the domain is shared. |
| Promotional announcement | Approved copy, a valid destination for any action and a named person responsible for removal. | Remove the section and spacing on rebuild. If timely expiry cannot be assured, omit time-sensitive offers. No automated outreach. |
| Future storefront | Separate approval, eligible processor, verified totals and fulfillment. A gift sale also requires an available issuer. | Block new affected sales before payment, including direct requests. Preserve support, redemption, refunds, disputes and history. |

Prefer no embeds initially. For any later frame require a descriptive title, keyboard exit and persistent local alternative. If failure or consent cannot be handled safely, use an approved link or omit it. Check [all eight location, map and review combinations](DATA_SECURITY_PRIVACY.md#embedded-services-and-location-privacy) including rejections, slow loads, declined consent and warm caches.

**Render only what is available.** For example, when the map is off, Contact receives only the cleared text and any approved directions. Omit the map wrapper and heading together. Let remaining sections fill the space through normal flow and grid gaps. If an active control disappears, move focus to the next logical heading or action. A slow review panel cannot gate page rendering or booking.

**Develop and remove independently.** Keep unfinished modules outside the public page tree and release imports. Use synthetic inputs locally or behind verified access controls on every preview path and asset. Keep previews unindexed and live writes disabled. An unrelated release must build without the module. Replace a module behind the same inputs or remove its references, links, jobs and cached files together.

**Check exclusion.** Hiding a navigation link leaves a routed file reachable. Keep the five core routes explicit. If optional pages are added later, generate only enabled paths from the route list. Compare the files in `dist/` with that list plus expected support files and assets. Exclude disabled modules’ imports and feature-only scripts, CSS, media and dependencies. Verify zero feature requests or connection hints on cold and warm loads. Check direct and alternate URLs return a safe fallback and future APIs deny disabled work, even for stale clients. Retire obsolete search entries separately.

**Stop and restore.** Keep current suspensions and a restricted record of who changed what, when, why, prior and effective states, revision and outcome outside the artifact being restored. Stop affected new activity, hold queued work, clear controlled caches and verify direct paths and external providers. Preserve protected recovery access and existing obligations. Reconcile in-flight work once with each authority. Retain audit, transaction and inventory history. Reapply withdrawals and deletions. Test older builds, deployments, configuration revisions and backups independently under [R06.05-B](REQUIREMENTS.md#r0605-restore-each-system-from-a-known-state). Unknown stop status keeps the feature off. Require fresh authorization, provider and dependency checks and reconciliation before reopening in stages. Recheck intent, consent, expiry and duplication before releasing held jobs.

## Presentation and performance

Use CSS custom properties in `tokens.css` for shared values and semantic roles such as surface, text, action, border and focus. Group type families, weights, sizes and line heights, spacing, readable widths, gutters, radii, shadows, depth, gradients, durations and easing. Centralize breakpoints and responsive rules in layout CSS. Keep component variants and interaction states close to their markup. Compare the [three D20 directions](DESIGN_SYSTEM.md#three-directions-to-explore) by varying tokens and composition on the same records and components. Preserve gold, periwinkle or indigo and warm neutrals or close variations. Final values and layouts await business-owner approval.

| [Audit risk](WEBSITE_AUDIT.md) | Proposed safeguard and check |
|---|---|
| Script-dependent menu and 62 hidden elements | Render visible content and wrapping navigation first. Only collapse after a working disclosure button is bound. Expose expanded state, support Escape and focus return, and restore a usable menu after resize or failure. Keep essential tasks script-free. |
| Overflow at 900 and 1,024 CSS pixels, obstructed anchors | Use flexible grids, shrinking children, wrapping addresses and bounded reading widths on large screens. Avoid fixed heights. Allow clearance for any sticky header. Recheck all 14 audited widths, 200% text and both mobile orientations. |
| Missing alternatives, unnamed frame, weak booking contrast | Require contextual alt text or empty alternatives for decoration. Use named links, logical headings, visible focus, non-color cues and touch spacing. Check hover, visited, pressed, disabled and focus states against the [WCAG 2.2 AA target](REQUIREMENTS.md#verification), including over gradients. |
| Oversized icon and mismatched font weights | Generate appropriately sized [responsive images](https://docs.astro.build/en/guides/images/), reserve dimensions and defer offscreen media. Use cleared local fonts with accurate weights, readable fallbacks and only necessary variants. Keep primary content visible during font failure. |
| Optional effects and external latency | Share base CSS, send only necessary enhancement scripts, skip nonessential motion under reduced motion and keep external resources off the critical path. Compare transfer, render and interaction measures on like devices and networks against owner-approved budgets. |

## Source of truth

| Boundary | Responsibility and limits |
|---|---|
| Public site and GitHub | Reviewed public source and copy, static navigation, contact and booking links. No forms, tracking, customer records or secrets needed. Review any hosting logs, recipients, retention and notices under D16. |
| MassageBook | Sole initial booking authority. Preserve existing intake, changes, reminders and associated obligations. Require approved migration before replacement. Preserve issuer support for existing certificates and memberships. No calendar mirror or assumed API access. |
| Square | Preferred where eligible for future commerce. Verify authority for each order, payment, balance, commercial customer and inventory record. Keep current processor and issuer records separate. Never copy stored payment methods. |
| Future server operations | Isolate supported provider adapters behind ordinary HTTP interfaces. Enforce authorization and validate input, totals, payment results, signed events and retries before fulfillment. Use approved hosted or SDK collection. No raw card data. |
| Future administration and data | Prefer provider dashboards. Require accountable access, MFA, server enforcement and restricted history for privileged work. Evaluate storage or identity only with a demonstrated need, export and tested recovery. Supabase remains undecided. |
| Sensitive information | Keep medical information in appropriately approved systems. No custom medical records, AI chatbot or unapproved health data flows. Follow the [security checklist](SECURITY.md) throughout. |

## Decision timing

| Before | Minimum agreement or evidence |
|---|---|
| Visual exploration | Accept the five page purposes, shared components, sample content, optional states, responsive and accessibility constraints in the [design handoff](DESIGN_SYSTEM.md#design-handoff). Plan private use of the owner’s screenshots. Obtain explicit Phase 3 authorization. No running project or host required. |
| Application initialization | Approve the root layout, compatible tool versions, dependency and lockfile policy, ignore rules, reproducible Windows commands and isolation from `docs/`. Resolve D18 hosting details, protected previews and the migration outline before setup. Obtain separate authorization. |
| Implementation | Approve relevant page, data and feature contracts, URL policy, design and content inputs, supported browsers and measurement plan. Verify permissions for affected previews. Review protected environments, migration outline, costs and fallback before relying on them. Obtain implementation authority. |
| Production release | Confirm rights, public facts, D16 disclosures and essential routes, D17 recovery objectives and tested restores, D18 host behavior and operational owners. Complete applicable Phase 5 and 9–11 checks, including authorized rollback and explicit cutover approval. |
| Future expansion | Decide D14 storage or identity needs only when justified. Revisit D15 visibility after safe migration. Defer remaining D16–D18 provider, commerce, administration and data choices until relevant. |

Keep core output portable. Review and lock dependencies, run separate [type checks](https://docs.astro.build/en/guides/typescript/) and static builds, document updates and removal, and compare limits, ongoing work, costs and exit options under the [free-first policy](PROJECT_OVERVIEW.md#free-first-development-and-operations). Target zero additional fixed monthly infrastructure cost. Spending requires approval. Separate local, protected preview and production environments and credentials. Verify HTTPS, restrictive headers, cache withdrawal and access on the eventual host. Rehearse migration and rollback with the exact artifact in isolation. Block promotion on missing evidence. Keep production changes under separate owner control.

## Core traceability

Each row links to both proposed cases A and B, including full prerequisites, decisions and phases. The technical owner verifies components, builds and procedures. The business owner approves public facts, design and operations. Use the [verification methods](REQUIREMENTS.md#verification) and record results by revision and case. The map covers all 31 core items. R14 applies throughout. Add conditional checks such as R06.03 only when relevant.

| Core item | Responsible component or process | Dependency or open choice | Verification focus and method |
|---|---|---|---|
| [R01.01](REQUIREMENTS.md#r0101-make-every-page-reachable) | Layout, navigation and 404 | Approved routes | Follow links with scripts blocked · Devices |
| [R01.02](REQUIREMENTS.md#r0102-help-customers-compare-services) | Category and card | Cleared offers, eligibility and fields | Vary field visibility and retire an offer · Review + Output |
| [R01.03](REQUIREMENTS.md#r0103-keep-location-disclosure-under-owner-control) | Location and metadata | Field and destination permissions | Withhold one address and change another · Review + Output |
| [R01.04](REQUIREMENTS.md#r0104-keep-layouts-usable-across-devices) | Layout CSS | Representative long content | Repeat width, zoom and rotation checks · Devices |
| [R01.05](REQUIREMENTS.md#r0105-support-keyboard-and-assistive-technology) | Header and section markup | Agreed browser and reader set | Trace focus, names and menu recovery · Devices + Output |
| [R01.06](REQUIREMENTS.md#r0106-make-actions-and-information-distinguishable) | Action styles and tokens | Accessible palette candidates | Measure all states and backgrounds · Devices + Review |
| [R02.01](REQUIREMENTS.md#r0201-protect-image-rights-and-customer-trust) | Image, fonts and credits | Rights, releases and permitted derivatives | Match credits and inspect metadata · Review + Output |
| [R02.02](REQUIREMENTS.md#r0202-keep-business-facts-and-claims-accurate) | Business and service records | Owner review of claims and coverage | Compare routes and reject conflicts · Review + Output |
| [R02.03](REQUIREMENTS.md#r0203-retain-recognizable-branding) | Layout and design tokens | Private references and owner sign-off | Compare all three directions · Review + Devices |
| [R03.01](REQUIREMENTS.md#r0301-change-shared-content-once) | Public records and validators | Field and destination rules | Change hours and reject bad URLs · Output |
| [R03.02](REQUIREMENTS.md#r0302-keep-presentation-consistent-as-features-grow) | Tokens and variants | Agreed style examples | Change one token and inspect consumers · Review + Output + Devices |
| [R03.03](REQUIREMENTS.md#r0303-respect-motion-preferences-and-loading-limits) | Media and enhancements | Agreed budgets and test conditions | Measure loads and block scripts or fonts · Devices + Output |
| [R03.04](REQUIREMENTS.md#r0304-keep-provider-changes-affordable-and-reversible) | Dependency and adapter review | Cost, terms and exit plan | Remove adapter and retest booking · Review + Output |
| [R03.05](REQUIREMENTS.md#r0305-change-one-feature-without-disturbing-others) | Feature selection and build | Affected routes and assets | Compare on and off, including caches · Review + Output |
| [R03.06](REQUIREMENTS.md#r0306-contain-dependency-and-provider-failures) | Dependency checks and sections | Approved alternatives | Break dependencies and isolate outage · Output + Rehearse |
| [R03.07](REQUIREMENTS.md#r0307-isolate-unfinished-work-and-privileged-changes) | Preview and release controls | Access policy and safe fixtures | Deny direct access and build without draft · Review + Output + Rehearse |
| [R03.08](REQUIREMENTS.md#r0308-keep-layouts-complete-in-every-supported-state) | Page composition | Representative combinations | Check reflow, links and focus · Devices + Output |
| [R03.09](REQUIREMENTS.md#r0309-preserve-obligations-and-restore-settings-safely) | Change history and support | Current authority and issuer access | Compare obligations across a pause · Review + Rehearse |
| [R03.10](REQUIREMENTS.md#r0310-fail-safely-and-control-emergency-recovery) | Suspension procedure | Independent stop record and host controls | Simulate invalid settings and exercise both stops · Output + Rehearse |
| [R04.01](REQUIREMENTS.md#r0401-preserve-the-booking-handoff) | Booking action | Approved URL and fallback | Check twelve placements and outage · Output + Devices |
| [R04.02](REQUIREMENTS.md#r0402-protect-current-appointments-and-obligations) | Provider continuity review | Issuer and support responsibilities | Trace existing obligations through change · Review + Rehearse |
| [R06.01](REQUIREMENTS.md#r0601-limit-every-disclosure-to-an-approved-purpose) | Public data review | D16 permissions and notices | Compare every field and recipient · Review + Output |
| [R06.02](REQUIREMENTS.md#r0602-prevent-requests-from-disabled-features) | Feature output and request review | Withheld markers and blocked providers | Count cold and warm request attempts · Output + Devices |
| [R06.04](REQUIREMENTS.md#r0604-keep-environments-and-public-source-separate) | Build and preview controls | D18 target and access separation | Inspect artifact and deny public preview · Output + Review |
| [R06.05](REQUIREMENTS.md#r0605-restore-each-system-from-a-known-state) | Recovery procedure | D17 objectives and independent copies | Time restores under active suspension · Rehearse |
| [R06.06](REQUIREMENTS.md#r0606-detect-and-contain-incidents) | Incident response | Escalation contacts and access recovery | Simulate disclosure, lost access and outage · Rehearse + Review |
| [R06.07](REQUIREMENTS.md#r0607-release-and-roll-back-safely) | Release procedure | Migration plan and explicit approval | Rehearse switch and rollback · Output + Devices + Rehearse |
| [R06.08](REQUIREMENTS.md#r0608-maintain-the-released-scope) | Maintenance plan | Assigned checks and escalation | Walk through missed review and update · Review + Rehearse |
| [R08.01](REQUIREMENTS.md#r0801-let-visitors-reach-the-business-directly) | Contact actions | Approved public destinations | Test isolated and absent handlers · Devices + Output |
| [R10.01](REQUIREMENTS.md#r1001-publish-accurate-search-results) | Layout metadata and sitemap | Canonical host and indexable facts | Compare discovery output with pages · Output + Review |
| [R10.02](REQUIREMENTS.md#r1002-protect-inbound-links-and-service-anchors) | Routes, anchors and host | D18 redirect behavior | Follow legacy URLs and fragments · Output + Devices |

**Technical references.** Official Astro and Cloudflare documentation linked above was reviewed on 2026-12-17. Recheck against chosen versions and host settings before use. Step 2.1 covers documentation only.
