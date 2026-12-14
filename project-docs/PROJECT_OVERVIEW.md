# Project overview

Golden Clover Recovery 2.0 is a redevelopment of the existing Golden Clover Recovery massage therapy and IV business website. Deliver a polished, accessible, mobile-friendly, one-stop customer experience and a straightforward business-owner interface, with minimal recurring cost and maximum maintainability.

## Owners and collaboration
The developer/technical owner manages implementation, testing, infrastructure and releases. The business owner approves business content, aesthetics and operational decisions and should be able to perform routine administration without code. ChatGPT supports planning, research, architecture and independent review; Codex supports implementation, verification and documentation maintenance. GitHub is the shared source of truth. ChatGPT Work is not a required separate workflow.

## Approved approach
- Retain useful branding, photography, fonts (verify usage rights), service descriptions and business information; redesign code and user experience from a clean modular foundation.
- Astro with custom HTML, CSS, TypeScript and design tokens; Cloudflare as hosting target; Square for payments and commerce where suitable; MassageBook retained initially. Supabase is optional, not a committed dependency.
- Permanent `main` (production) and `develop` (ongoing work). Manual production authorization only. Primarily manual device testing with basic automated build/type validation.
- Target zero additional fixed monthly website infrastructure cost, not zero total business cost. Existing subscriptions, domain renewals, payment fees, communications, compliance and reliability may require expenditure. Approve costs explicitly before activation.

## Boundaries
No custom medical records system or AI chatbot. Accounting/AI accounting/custom agents and customer self-service accounts are lower/future priorities. No requirement to build every integration if an existing provider adequately meets the need. Minimize data collection, duplicate data and vendor lock-in. Healthcare, privacy, payment and operational requirements must be validated before enabling relevant features.
