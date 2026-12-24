# Phase 15: Security Hardening & OWASP ASVS Level 2 Checklist

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 15 — Security Hardening & Testing  
**Standard:** OWASP ASVS Level 2  
**Date:** 2026-12-23

---

## 1. Controls Implemented & Verified

| OWASP ASVS L2 Area              | Control Implemented                                                                                                                                                                                                                                     | Where Verified                                                                                                                                                                                    |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **V14 / Transport & Headers**   | HTTPS redirect behind proxy (`NODE_ENV=production`), `HSTS` (`max-age=31536000; includeSubDomains; preload`), strict `CSP` (`default-src 'self'`), `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Referrer-Policy`, `Permissions-Policy`. | [security-middleware.ts](file:///f:/addis%20real%20state/apps/api/src/modules/security/security-middleware.ts), [security.test.ts](file:///f:/addis%20real%20state/apps/api/src/security.test.ts) |
| **V2 / Auth & Session**         | Phone OTP with attempt/resend limits, Argon2id hashing, 15m access tokens, rotating refresh tokens with reuse revocation, `HttpOnly; Secure; SameSite=Strict` cookies, mandatory TOTP MFA for `admin`/`support`, device/session list + `logout-all`.    | [auth.service.ts](file:///f:/addis%20real%20state/apps/api/src/modules/auth/auth.service.ts), [auth.test.ts](file:///f:/addis%20real%20state/apps/api/src/auth.test.ts)                           |
| **V4 / Access Control (IDOR)**  | Server-side role & row-ownership checks on orders, listings, deliveries, chat threads, KYC documents, disputes, fraud queue, and approved-network gating on `/admin/*`.                                                                                 | [orders.service.ts](file:///f:/addis%20real%20state/apps/api/src/modules/orders/orders.service.ts), [admin.test.ts](file:///f:/addis%20real%20state/apps/api/src/admin.test.ts)                   |
| **V5 / Input, XSS, SQLi, SSRF** | Parameterized DB schema/queries, `escapeHtml`, `isSafeExternalUrl` (blocks HTTP, loopback, RFC1918, `169.254.169.254`, `file://`), server-side price recalculation, spam filtering on reviews, phone masking in chat.                                   | [security-middleware.ts](file:///f:/addis%20real%20state/apps/api/src/modules/security/security-middleware.ts), [catalog.test.ts](file:///f:/addis%20real%20state/apps/api/src/catalog.test.ts)   |
| **V12 / File Uploads**          | Real magic-byte check (JPEG/PNG/WebP), 2 MB cap, metadata stripping (EXIF/tEXt/XMP), safe UUID naming, `nosniff` + immutable cache headers.                                                                                                             | [image-pipeline.ts](file:///f:/addis%20real%20state/apps/api/src/modules/catalog/image-pipeline.ts)                                                                                               |
| **V13 / Rate Limiting & CSRF**  | Sliding-window rate limiter on `login`, `otp`, `search`, and `checkout` (`429` + `Retry-After`); CSRF `Origin` allowlist on mutating requests (excluding HMAC-signed `/webhooks/chapa`).                                                                | [security-middleware.ts](file:///f:/addis%20real%20state/apps/api/src/modules/security/security-middleware.ts), [security.test.ts](file:///f:/addis%20real%20state/apps/api/src/security.test.ts) |
| **V6 / Cryptography & Secrets** | AES-256-GCM encryption for KYC documents & sensitive fields (`encryptSensitiveField`), auto-deletion after retention, secrets injected via env/vault (never hardcoded or sent to browser), pre-commit secret scanning hook.                             | [document-vault.ts](file:///f:/addis%20real%20state/apps/api/src/modules/sellers/document-vault.ts), [.githooks/pre-commit](file:///f:/addis%20real%20state/.githooks/pre-commit)                 |
| **V7 / Payments & Audit**       | Server-only Chapa initialize/verify, exact integer-santim & currency check, HMAC-SHA256 webhook verification, idempotency keys, daily reconciliation, immutable audit logs.                                                                             | [payments.service.ts](file:///f:/addis%20real%20state/apps/api/src/modules/payments/payments.service.ts), [payments.test.ts](file:///f:/addis%20real%20state/apps/api/src/payments.test.ts)       |

---

## 2. Security Testing & Scan Status

- **Static Analysis:** ESLint `strictTypeChecked` + TypeScript `strict: true` — **0 errors, 0 warnings**
- **Dependency Audit:** `npm audit --audit-level=high` — run in CI and verified locally
- **Secret Scanning:** `.githooks/pre-commit` active on repo
- **Container Scanning:** Trivy (`CRITICAL,HIGH`, `exit-code: 1`) configured in [.github/workflows/ci.yml](file:///f:/addis%20real%20state/.github/workflows/ci.yml)
- **Automated Penetration Checks:** All 13 API test suites cover IDOR, OTP brute-force, token reuse, malicious uploads, price tampering, webhook forgery, amount mismatch, POD brute-force, spam/fake reviews, CSRF, SSRF, and rate limiting.
- **Pre-Launch Human Action:** Schedule an independent third-party penetration test against the staging deployment in Ethiopia before public launch, and ensure production secrets (`AUTH_TOKEN_SECRET`, `KYC_VAULT_KEY_HEX`, `CHAPA_SECRET_KEY`, `CHAPA_WEBHOOK_SECRET`) are loaded from your secrets manager / vault.
