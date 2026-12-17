# Security, privacy and recovery

Security is a continuous requirement, not a final-phase activity. This document is a baseline checklist, not a finding of compliance or legal advice.

The [Step 1.9 assessment](DATA_SECURITY_PRIVACY.md) maps current and possible data flows, proposes [release checks](DATA_SECURITY_PRIVACY.md#release-gates) and assigns [risks for review](DATA_SECURITY_PRIVACY.md#risk-register). It distinguishes existing provider responsibilities from future GCR controls. D14–D18 remain pending. Keep account evidence, incident details and recovery material outside this public project.

## Data boundaries and access
- Repository is public at initialization. Never commit credentials, tokens, private business records, customer data, medical data, raw card data or private exports. Do not store secrets in public assets, generated bundles, logs or shared documentation. Use environment-specific secret storage, least privilege, MFA and secret scanning/review.
- Determine applicable healthcare/privacy rules, contractual obligations and provider suitability (including BAAs where required) before any flow that may disclose health-related information, including appointment details, forms, tracking, logs, analytics and communications. Minimize data and avoid unapproved third-party trackers. No custom medical records; no PHI in free-tier Supabase or unapproved systems. Use synthetic test data.
- Admin authentication and server-side authorization are mandatory for privileged operations. Deny by default; validate inputs; use appropriate session security, CSRF protections, rate limits, security headers and audit trails. If Supabase is approved, verify RLS and grants on exposed data; keep privileged keys server-side.
- [Feature controls](ARCHITECTURE.md#feature-controls) govern availability only. A flag never grants permission. Authentication, authorization, privacy, consent, payment verification, fraud controls and required audit records apply in every state. Reject unauthorized changes, including via direct requests or restored settings. Preserve protected reconciliation and recovery access during suspension. Keep private configuration and change history out of public output and Git.

## Commerce and booking
Use approved Square SDK/hosted card collection; no raw card handling. Validate prices, currency, availability, taxes/shipping as applicable, and order totals server-side. Authenticate webhooks, handle retries/idempotency, verify processor results before fulfillment, prevent duplicate charges and inventory races, test failures/refunds, review PCI scope and fraud controls. Use sandbox credentials and separate environments. Never accept two unsynchronized booking sources. Document cancellation/refund, consent and communication policies.

## Hosting and release
Preserve current production settings while developing. HTTPS, restrictive appropriate headers, secure secret configuration, protected previews, dependency review, build/type checks and manual device testing. Production release only with owner approval, rollback plan, and verification of redirects, booking and checkout. Do not change repository visibility while GitHub Pages depends on it without a safe migration plan.

## Backups
Current source preservation: local repository, GitHub history, local baseline ZIP and two original ZIPs. This is not yet a complete off-site backup or business recovery solution. Plan encrypted independent copies, ideally 3-2-1, with retention, access and restore testing. Provider exports must be supported and privacy-approved. If Supabase is used, independently export database and storage files; verify actual plan backup/restore capabilities. Do not rely solely on Git or a database provider for business recovery. Document recovery objectives, frequency, responsibilities, credentials recovery and test results before launch of relevant functions. Keep backups outside Git.
