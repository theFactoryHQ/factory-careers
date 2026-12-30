# Changelog

Notable Factory Careers product and operator changes are recorded here. The
inherited Reqcore record is preserved separately in
[`docs/reference/REQCORE_CHANGELOG.md`](docs/reference/REQCORE_CHANGELOG.md).

Entries follow [Keep a Changelog](https://keepachangelog.com) and focus on
outcomes visible to recruiters, administrators, operators, integrators, and
self-hosters.

---

## Unreleased

### Added

- Added a commissioning-gated workflow to rotate Factory Careers Microsoft sign-in and calendar credentials before they reach the expiry warning window.
- Added the Factory development-knowledge writeback contract for durable
  architecture, deployment, CI, infrastructure, lifecycle, and operations work.
- Added append-only migration enforcement, base-to-branch PostgreSQL upgrade rehearsal, and an exact-commit production deployment gate.
- Added five-minute public-path monitoring, exact-deploy and daily full application canaries, sanitized incident lifecycle automation, and rate-limited operational alerts.
- Added AES-256-GCM application intake recovery with seven-day retention, delayed-submission receipts, idempotent owner replay, metadata-only CLI operations, key rotation, and scheduled expiry cleanup.
- Added CLI batch inspection and resumption plus organization-wide missing-only scoring, finite wait controls, and stable nonzero outcomes for failed, cancelled, or timed-out processing.
- Added independent application email preferences for each member and the shared careers inbox, with immediate, daily, weekly, monthly, and off cadences in dashboard settings and the authenticated CLI.
- Added a durable application notification worker with database-triggered event capture, grouped digest emails, tenant isolation, leases, bounded retries, and provider idempotency.
- Added disabled-by-default durable private-document erasure processing with aggregate instance-admin status, confirmed bounded drains, and CLI parity.

### Changed

- Updated the transitive `parse5` and `hast-util-raw` packages to 8.1.1 and 9.2.2, including parse5 security fixes for HTML parsing and serialization.
- Global OIDC sign-in now finishes at `/api/auth/callback/oidc`. Identity providers that still list `/api/auth/oauth2/callback/oidc` need that redirect URI updated before the next sign-in.
- Updated production npm dependencies for AI providers, S3, OpenTelemetry, Nuxt, PostHog, Mammoth, Nodemailer, Resend, Undici, Zod, and Drizzle.
- Updated development npm dependencies for axe-core Playwright, Playwright, Node types, ESLint, Vitest, and vue-tsc.
- Updated Nodemailer from 9.1.1 to 10.0.2.
- Updated production npm dependencies for AI providers, S3, Drizzle, PostHog, Resend, and tsx.
- Updated production npm dependencies for AI providers, S3, Better Auth, PostHog, Resend, Undici, Zod, and the careers CLI.
- Updated development npm dependencies for Playwright, Node types, React types, and ESLint.
- Updated production npm dependencies for AI providers, S3, OpenTelemetry, PostHog, Mammoth, Nodemailer, Resend, Zod, and the careers CLI.
- Updated development npm dependencies for ESLint and vue-tsc.
- Updated development npm dependencies for axe-core Playwright, Nuxt ESLint, and ESLint.
- Updated the GitHub Actions github-script action from v8 to v9 for application, canary, and SSO incident workflows.
- Updated production npm dependencies for AI providers, S3, Better Auth SSO, Nuxt MDC, PostHog, Mammoth, Nodemailer, and Resend.
- Updated the supported application, authentication, observability, testing, and GitHub Actions dependency sets, including Nuxt 4.5 and the current checkout and Node setup actions.
- Made shareable invite links a one-time reveal and stored only one-way token hashes, while preserving previously distributed links through migration.
- Kept pre-made scoring rubrics consistent across job creation, job editing, API, and CLI paths.
- Made CI compare ordinary changelog additions with the pull request merge base, preserve its existing Unreleased entries, and reject stale or unfinalized release PRs before publishing and validating the exact versioned GitHub Release body.
- Shared typed job create and update contracts across the dashboard and API while preserving deliberate null-versus-omitted field behavior.
- Made the generated Nuxt ESLint configuration a required local and pull-request gate, and clarified that host development runs on port 3001 while the full Docker stack remains on port 3000.
- Ran the PR title lint, CodeQL, and secret-scan checks on the self-hosted CI runners.
- Turned off automated CodeRabbit pull request reviews.
- Installed the shared `@caffeinebounce/email` transactional email package from the public npm registry, removing the GitHub Packages read token requirement for local installs and Docker builds.

### Fixed

- Updated the pinned `node-forge` transitive dependency to 1.6.0, closing CVE-2026-159117 (GHSA-9qhm-wq3j-j774) and later node-forge advisories.
- Updated the pinned `tar` transitive dependency to 8.2.3, closing GHSA-q6pp-gp3x-fc7h, GHSA-qxp6-2fh7-hvwj, and GHSA-4fq2-59rh-c7cw.
- Raised the Node.js 22 pin to 22.24.0 for local development, CI, and the Docker runtime image on Alpine 3.24.
- Retried pull-request `npm ci` installs after transient registry timeouts on the self-hosted validation runner.
- Pinned the application Docker image to Node 22.23.5 on Alpine 3.24 so `postgresql16-client` remains available for in-container database backups after Alpine 3.25 removed that package.
- Updated the physical address in Factory Careers email footers to 5350 Wilshire Blvd #36043, Los Angeles, CA 90036.
- Use the orange Factory dot for the Careers browser tab and home-screen icons.
- Pinned Node.js 22.23.5 for local development, CI, and the Docker runtime image, and raised the Node 22 engines floor to that security release.
- Updated the pinned `node-forge` transitive dependency from 1.4.1 to 1.4.3.
- Resolved Nuxt, `@nuxt/nitro-server`, and `@nuxt/schema` at 4.6.4 for the Nuxt 4.6.4 security release.
- Updated the pinned `readdir-glob` override from 2.0.2 to 3.0.0 so Nitro 2.13.6 can load its archiver dependency.
- Microsoft sign-in and Outlook calendar monitoring notify once per incident and label expiry warnings separately from outages.

- Upgraded Better Auth and `@better-auth/sso` to 1.7.15, closing the OAuth-state magic-link sign-in advisory (GHSA-965c-763c-88jm / CVE-2026-110862). Device approval now shows the requesting client and requested permissions, and device-code lookups are unique.
- Upgraded Vue I18n and `@intlify/*` to 11.4.17 so translation parameter escaping covers the reported cross-site scripting cases.
- Updated the pinned `fast-xml-parser` transitive dependency to 5.11.2 so Better Auth SSO 1.7.15 uses its declared parser range.
- Included each control's visible label in the accessible name for the account menu, chatbot pickers, and Microsoft sign-in button.
- Updated the pinned `source-map-js` transitive dependency to 1.2.2 to resolve a denial-of-service advisory in indexed source maps.
- Pinned local and CI MinIO image pulls to Quay so setup, backup rehearsal, and Playwright storage jobs no longer fail when Docker Hub stops serving the pinned release.
- Pinned MinIO to the elestio image digest of community RELEASE.2025-09-07, and mc to its original RELEASE.2025-08-13 digest, so Compose, CI, and backup rehearsal can start object storage without a Quay or Docker Hub login.
- Updated the pinned Vite, Vue I18n, Better Auth, DOMPurify, htmlparser2, and domutils dependencies to resolve current high-severity npm audit advisories.
- Updated the pinned `js-yaml` and `svgo` transitive dependencies to 4.3.2 and 4.1.0 to resolve current high-severity npm audit advisories.
- Updated the pinned `@xmldom/xmldom` transitive dependency to 0.8.15 to resolve current XML parser security advisories.
- Stopped treating expected `/api/readyz` 503 responses during deploys as Microsoft SSO credential failures, and kept operational alert copy specific to the check that actually failed.
- Closed privacy requests whose document-erasure tombstone received its privacy link after the worker had already claimed it.
- Attached a privacy request to an existing unlinked document-erasure tombstone so fulfillment cannot complete while that object is still outstanding.
- Kept applicant privacy requests in review until durable private-document erasure finishes, preserved explicit denied or cancelled dispositions, and derived operator warnings from actual outstanding erasure work.
- Made bulk scoring-criteria replacement atomic and rejected duplicate criterion keys before any database write.
- Separated host-global update and backup administration from tenant ownership with an explicit, default-deny Better Auth user-ID allowlist.
- Applied PostgreSQL journal entries in separate atomic transactions so deferred trigger work cannot block a later migration during production upgrades.
- Prevented browser autofill from causing public applications to report success without being saved.
- Distinguished missing public jobs and dashboard records from temporary load failures, and added Retry on those pages so applicants and recruiters can recover without being told the record is gone.
- Associated public application validation errors with their fields, moved keyboard focus to the first invalid control, and forwarded `aria-invalid` through shared dropdowns.
- Loaded the Factory logo in operational alert emails from the first-party careers site instead of the retired external asset host.
- Kept production storage readiness and encrypted intake buffering compatible with the private applicant-document bucket MIME policy.
- Suppressed all candidate and internal notifications for authenticated synthetic applications and removed their database, queue, and storage artifacts after each probe.
- Kept public job listings current within 60 seconds, disabled application-page caching, and made posted dates identical during server rendering and hydration.
- Made production readiness require the least-privilege application database role and a real storage write, HEAD, and delete probe, with startup failing closed on either dependency.
- Kept the job sub-navigation to one Add, status, and actions control set while moving between Pipeline, Table, Application, AI, and Settings.
- Updated the pinned Nano ID, DOMPurify, and tar transitive dependencies to resolve current security advisories.
- Established migration 0059 as the audited production-ledger baseline while retaining full modeled-schema verification for inherited migrations that predate complete ledger tracking.
- Made production startup apply every bundled database migration with a dedicated DDL role, verify the migration ledger and modeled schema, and fail readiness before serving traffic when either check drifts.
- Routed provider-ID Microsoft sign-in through the server-owned SSO entry point so operator-configured provider changes cannot leave the admin login button on a stale hardcoded slug, and preserved invitation or redirect context when SSO startup fails.
- Added rollback-safe SSO client-secret storage across mixed application versions and proactive Microsoft credential monitoring with expiry and incident alerts.
- Encrypted organization OIDC client secrets at rest, backfilled existing providers safely, and kept SSO registration, discovery, and callbacks transparent.
- Made immediate and delayed candidate acknowledgement and rejection emails durable across deploys and restarts, with idempotent delivery and bounded retries.
- Bound application-owned OIDC discovery and organization-configured custom AI requests to validated public DNS answers without weakening TLS hostname verification.
- Made Jobs, Candidates, and Applications dashboard lists complete beyond their first API page, with accurate ranges and full-result search, filtering, and sorting.
- Kept chatbot conversations sendable beyond fifty stored messages by bounding only the recent model context.
- Identified server logs and analytics as Factory Careers in production telemetry.
- Made application notification retries and exhausted deliveries emit sanitized structured telemetry for operators.
- Prevented expired application notification workers from overwriting delivery state owned by a newer queue attempt.
- Kept member application notifications from disappearing when application and database time zones differ.
- Gave Render-hosted users independent client-IP rate-limit buckets behind the managed ingress.
- Kept source, release, and issue-report links consistently pointed at the Factory-owned repository.
- Kept the application status filter synchronized with filtered and unfiltered dashboard navigation.
- Removed the verbose search-scope helper from the job pipeline.
- Made AI usage charts render a true rolling 30-day window with readable scales, quiet-day gaps, compact bars, period totals, and accessible daily details.
- Pinned recruiter-search database functions to trusted schemas, protected device authorization with row-level security, and indexed durable-processing relationships used during cleanup.
- Protected internal recruiter-search and durable-processing tables with the same server-role-only row-level security boundary used by existing production data.
- Kept large job pipelines stable with bounded server pagination, accurate filtered stage counts, identity-safe selection, and application-scoped interview history.
- Kept ordinary application and job-pipeline lists available while the optional application search index is being migrated during a deployment.
- Bound score details and reviewer feedback to the exact persisted analysis run, kept the last successful result visible after a failed re-score, and isolated candidate and scoring state when switching applications.
- Preserved pending upload reconciliation work across restarts and retained cancelled processing history when documents or parent records are removed.
- Classified parsed, text-free, retryable, and permanently failed PDF, DOCX, and DOC parsing outcomes with stable result codes.
- Made bulk missing-score analysis and document reprocessing resumable through tenant-scoped batches with bounded retries, sanitized status, and an opt-in background worker.
- Kept recruiter scoring and document-reparse actions accurate while durable work is running, with visible progress, safe application/job switching, and terminal-only refreshes.
- Restored `is empty` property filtering and applied property filters within the active organization and job at the database layer.

## [1.0.0](https://github.com/theFactoryHQ/factory-careers/releases/tag/v1.0.0) (2026-07-16)

This is the first independent Factory Careers release after the Reqcore fork.
Earlier inherited history remains available in the archive.

### Added

- Factory-branded public job board and application experience with configurable forms, private document uploads, source attribution, structured job descriptions, divisions, and salary visibility controls.
- Organization access controls for invitations, join requests, signup-domain allowlists, Microsoft SSO, role-based permissions, and tenant-scoped administration.
- Authenticated Factory Careers CLI with structured JSON output and agent-friendly automation for supported recruiting and system workflows.
- AI-assisted recruiting workflows for resume parsing, candidate analysis, scoring criteria, provider configuration, model discovery, and recruiter chatbot experiences.
- Microsoft and Google calendar integration paths for interview scheduling, invitations, responses, and synchronization.
- Operational validation for Render, Supabase Postgres, S3-compatible private storage, backups, release verification, and production environment contracts.
- Cluster 8 career-page guidance covering conversion, search optimization, Google for Jobs structured data, ATS selection, and self-hosted deployment.

### Changed

- Re-established the changelog as a Factory Careers product record, with future changes collected under Unreleased and versioned when published.
- Kept the curated changelog independent from release-please generation, with an explicit finalization command for future release pull requests.
- Corrected the update experience and release links to use Factory-owned GitHub sources.
- Repositioned the product from a branded Reqcore fork to Factory's hiring and applicant-tracking system, with Factory-owned product, security, deployment, and automation decisions.
- Improved dashboard responsiveness and navigation with shared caching, prefetching, keep-alive behavior, and lazy-loaded detail panels.
- Unified Factory branding and transactional email behavior across public, authentication, dashboard, and candidate communication surfaces.

### Fixed

- Distinguished a pending first Factory GitHub release from network or service failures in the Updates experience.
- Kept the Updates status icon synchronized with manual release checks.
- Hardened public application uploads, authorization boundaries, tenant isolation, dependency security, and production validation gates.
- Bundled the PDF parsing worker required to process candidate resumes reliably in production.
- Restricted the PostHog browser proxy to required SDK routes with bounded streaming, safe headers, and separate ingestion and asset rate limits.
- Bound delegated calendar integrations to organizations, enforced administrator-only shared-calendar changes, protected reconnect races, and retried pending Google webhook setup.
- Required organization settings permission for compliance reporting and suppressed protected-dimension results for cohorts smaller than five.
- Kept database connection credentials out of Drizzle configuration diagnostics.
- Enforced inclusive public job closing dates with a legacy deadline backfill, atomic submissions, application-bound uploads, and serialized document-cap reservations.
- Scored each application from its submitted resume, with a deterministic fallback for legacy uploads.
