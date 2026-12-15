# Project overview

Golden Clover Recovery 2.0 is a redevelopment of the existing Golden Clover Recovery massage therapy and IV business website. Deliver a polished, accessible, mobile-friendly, one-stop customer experience and a straightforward business-owner interface, with minimal recurring cost and maximum maintainability.

## Owners and collaboration
The developer/technical owner manages implementation, testing, infrastructure and releases. The business owner approves business content, aesthetics and operational decisions and should be able to perform routine administration without code. ChatGPT supports planning, research, architecture and independent review; Codex supports implementation, verification and documentation maintenance. GitHub is the shared source of truth. ChatGPT Work is not a required separate workflow.

## Approved approach
- Evolve the recognizable Golden Clover Recovery identity on a clean modular foundation. Keep the original primary colors or close variations and reuse approved branding and authentic photography. Verify content and usage rights before publication. The [design system](DESIGN_SYSTEM.md) describes the direction and the choices reserved for Phase 3.
- Astro with custom HTML, CSS, TypeScript and design tokens; Cloudflare as hosting target; Square for payments and commerce where suitable; MassageBook retained initially. Supabase is optional, not a committed dependency.
- Permanent `main` (production) and `develop` (ongoing work). Manual production authorization only. Primarily manual device testing with basic automated build/type validation.

## Free-first development and operations

Use existing capabilities and suitable free options first. Target $0 in additional fixed monthly website infrastructure costs. The [current operating baseline](BUSINESS_OPERATIONS.md) includes an existing MassageBook Practice subscription, Square processing fees and a separate domain renewal. Keep those costs distinct from proposed additions.

Avoid new recurring expenses during initial development unless essential business, security, privacy or reliability needs justify them. For **every paid service proposal**, document the following for owner review under [D10 and D19](DECISIONS.md).

- Explain its purpose, the business need and the impact of going without it.
- Estimate one-time, recurring and usage costs. Identify fees, limits, reliability concerns and what could increase costs.
- Compare suitable free alternatives and existing tools. If none meets the need, explain why.
- Describe replacement options, how to export or migrate data and what a switch would involve.
- State which costs and actions need approval. Obtain explicit owner approval before activating a paid service or incurring any charge, including an essential exception.

Keep actual subscription amounts, private estimates, billing evidence and account details outside the public repository.

## Boundaries
No custom medical records system or AI chatbot. Accounting/AI accounting/custom agents and customer self-service accounts are lower/future priorities. No requirement to build every integration if an existing provider adequately meets the need. Minimize data collection, duplicate data and vendor lock-in. Healthcare, privacy, payment and operational requirements must be validated before enabling relevant features.
