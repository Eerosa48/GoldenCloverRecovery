# Golden Clover Recovery 2.0 — Contributor instructions

These instructions apply to the entire repository. Read `project-docs/PROJECT_STATUS.md`, `PROJECT_OVERVIEW.md`, `REQUIREMENTS.md`, `ARCHITECTURE.md`, `SECURITY.md`, and `DECISIONS.md` before beginning work; consult the roadmap and design system as needed. The repository documentation is the shared source of truth for ChatGPT, Codex and the owners. An approved decision takes precedence over a proposal; ask the owner about conflicts rather than silently changing requirements.

## Workflow
- Work only on `develop`; confirm branch and working tree before edits. Do not discard unrelated changes. No extra branches unless the owner explicitly changes the policy.
- `main` is production. Do not merge, push to `main`, change hosting/DNS, change repository visibility, enable paid services, create production resources, or use live payment/booking credentials without explicit owner approval. Do not push even to `develop` unless authorized; present changes for review first.
- Before implementing, describe scope, dependencies, affected files, risks, and verification plan. Keep changes small and focused. Avoid unrelated refactors and unnecessary dependencies. Preserve the existing website under `docs/` until a migration plan is approved.
- Build using Astro, custom HTML/CSS/TypeScript, reusable components and centralized design tokens. Prefer static output and minimal client JavaScript. Add server-side behavior only when needed; isolate provider-specific adapters. Do not adopt other frameworks or databases without a justified approved decision.
- For every change run relevant build/type checks and targeted validation, report failures and untested paths, and provide a manual test checklist. Do not claim checks passed unless run. Dedicated automated test frameworks are deferred, not a prohibition on lightweight tests for critical logic.
- Update `PROJECT_STATUS.md` with completed work, checks, blockers and next step. Update relevant requirements/architecture/design/security documents when implementation changes them; log approved decisions in `DECISIONS.md` and meaningful implemented changes in `CHANGELOG.md`. Record proposed decisions as pending. Do not store private business information in these documents.
- Keep source and docs in Git; backups and secrets outside Git. Never commit customer information, payment data, medical data, credentials, private exports, or real data in screenshots/test fixtures. This repository is public at initialization. Use synthetic test data and sandbox accounts.
- Treat payments, identity, permissions, booking conflicts, privacy and data loss as high-risk. Do not build a raw card processor or medical records system. Use Square-hosted/SDK payment collection and server-side verification; no raw card data handled by our code. Never route potentially sensitive health-related data through unapproved services. See SECURITY.md.
- Maintain the approved cost target. Document fees, limits, reliability and migration implications before proposing any service. Never activate paid plans or incur charges without approval.

## Context and handoffs
- At natural milestones, preserve the result, checks, unresolved work and next safe action in a concise progress note. During authorized documentation work, keep `project-docs/PROJECT_STATUS.md` current. Respect read-only scopes and keep private details out of shared records.
- After any compaction, reread this file and the required documents above. Verify the repository, `develop`, HEAD, staged, unstaged and untracked changes. Reconcile the latest owner instructions and outstanding approvals with the work already done. Check partial results before retrying any operation. Pause on conflicting state or unclear authority.
- Use milestones when reliable context readings are unavailable. Never invent or estimate a utilization percentage or use cumulative token consumption as a substitute. Numerical alerts remain disabled pending validation and independent review.
- When transitioning, summarize authorized scope, branch and commit, unpublished changes, checks and gaps, blockers, pending decisions and next safe action. Recommend a fresh thread between major phases. Never create a thread automatically. A handoff, compaction or new phase grants no additional permission.
- Follow these procedures even if the optional recovery hook is unavailable. See `project-docs/CONTEXT_MANAGEMENT.md` for verification and rollback.

## Communication
Report what changed, why, files affected, tests performed/results, limitations, risks, owner actions and next recommended step. Use plain language for business-owner workflows. Do not assume ChatGPT can see uncommitted local files; share state via reviewed commits pushed to `develop`.
