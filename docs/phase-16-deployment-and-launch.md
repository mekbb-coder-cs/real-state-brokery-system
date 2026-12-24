# Phase 16: Testing, Deployment, Monitoring & Launch Plan

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 16 — Testing, Deployment, Monitoring & Launch  
**Date:** 2026-12-23

---

## 1. Testing & Device Matrix

- **Unit, Integration & E2E Tests:** 13/13 automated test suites in `apps/api` covering auth/OTP/MFA, RBAC/IDOR, seller onboarding/KYC vault, catalog/Amharic search/malicious uploads, cart/idempotent checkout/concurrency, Chapa payments/webhooks/reconciliation, delivery/POD/location deletion, verified reviews/chat/notifications queue retries, admin disputes/fraud/network gating, and security headers/CSRF/SSRF/rate limiting.
- **Load Testing (Holiday Peak):** Run `node scripts/load-test.mjs` (configurable `LOAD_CONCURRENCY` and `LOAD_REQUESTS`). Target: **0 errors**, **p95 < 1000 ms** (baseline results logged on staging).
- **Cheap Android & Slow Network Testing:** Test on a low-RAM Android device (e.g., 2–3 GB RAM, Chrome) under throttled 3G (750 kbps / 300 ms RTT):
  - FCP ≤ 2.5s, usable interaction ≤ 4.0s
  - Ge'ez (`አማርኛ`, `ትግርኛ`) and Afaan Oromo text readable with zero clipping
  - All tap targets ≥ 48 × 48 px and checkout retry-safe on dropped connections

---

## 2. Zero-Downtime Deployment & Rollback (Docker + Nginx)

Reverse proxy config: [addis-market.conf](file:///f:/addis%20real%20state/deploy/nginx/addis-market.conf).

### Blue/Green Release Steps

1. Build new immutable Docker image tagged with Git SHA: `docker build -t addis-api:<sha> .`
2. Start new container on standby port (`3002` green while `3001` blue serves traffic).
3. Wait for `GET http://127.0.0.1:3002/healthz` and `/readyz` to return `200 OK`.
4. Switch Nginx `upstream addis_api` to `127.0.0.1:3002` and run `nginx -t && systemctl reload nginx`.
5. Keep `3001` running for 15 minutes as an instant fallback.

### Rehearsed Rollback Plan (< 60 Seconds)

1. Point Nginx `upstream addis_api` back to the previous healthy port (`127.0.0.1:3001`).
2. Run `nginx -t && systemctl reload nginx`.
3. If a DB migration must be reverted, run `db/migrations/0001_initial_schema.down.sql` (verified in CI).
4. Record the incident and root cause before re-attempting rollout.

---

## 3. Monitoring, Alerts & Encrypted Backups

- **Structured Logs:** Local JSON logs with PII/token/secret redaction (never log passwords, OTPs, full phones, or Chapa keys).
- **Uptime Alerts:** Poll `/healthz` every 30s; alert Operations via SMS/Telegram after 2 consecutive failures.
- **Error Tracking:** Self-hosted **GlitchTip** inside Ethiopia so stack traces containing user context never leave the country.
- **Encrypted Backups & Restore Drill:** Managed by [backup-and-restore-drill.sh](file:///f:/addis%20real%20state/scripts/backup-and-restore-drill.sh):
  - Daily AES-256-CBC (PBKDF2) encrypted `pg_dump` + SHA-256 checksum synced to a **second physically separate Ethiopian facility**.
  - Weekly restore drill into a clean database verifying table counts and sample integrity.

---

## 4. Incident Response Runbook & Support Process

1. **Detect & Acknowledge (≤ 15 min):** Uptime/error alert or support escalation triggers Incident Lead.
2. **Mitigate (≤ 60 min):** Roll back deploy, block offending IP/account, or disable failing payment method (keep COD available if gateway is down).
3. **Notify (Legal/Privacy):** For any confirmed/suspected personal data breach, execute [phase-2-data-inventory-and-breach-plan.md](file:///f:/addis%20real%20state/docs/phase-2-data-inventory-and-breach-plan.md) (confirm 72-hour regulatory notice rule under Proclamation No. 1321/2024 with counsel).
4. **Support Escalation:**
   - **Tier 1 (Support):** Order lookup, delivery status, disputes, approved refunds (all logged).
   - **Tier 2 (Admin/Ops):** Seller/agent suspension, confirmed fraud, Chapa daily reconciliation mismatches.
   - **Tier 3 (Engineering):** Outages, webhook failures, security incidents.

---

## 5. Phased Beta Launch & Post-Launch Cadence

- **Beta Scope:** Launch first in **one area (Bole sub-city)** with ~10–15 verified sellers and ~5–10 delivery agents for 2 weeks.
- **Exit Criteria to Widen Launch:** ≥ 90% order completion, < 5% dispute rate, 0 unreconciled payments, 0 high/critical bugs.
- **Post-Launch Routine:**
  - **Weekly:** Review error rates, failed payments, and admin/support audit logs.
  - **Monthly:** Patch OS, Docker base images, and npm dependencies (`npm audit --audit-level=high`).
  - **Quarterly:** Repeat OWASP ASVS Level 2 security review and restore drill.

---

## 6. Done Criteria Sign-Off

| Criterion                        | Status                  | Evidence / Date                                     |
| -------------------------------- | ----------------------- | --------------------------------------------------- |
| **Backup restored successfully** | ☐ Pending Staging Drill | _Run `scripts/backup-and-restore-drill.sh restore`_ |
| **Small-area beta passes**       | ☐ Pending Beta (Bole)   | _Complete 2-week pilot metrics_                     |
| **Rollback rehearsed**           | ☐ Pending Staging Drill | _Rehearse blue/green Nginx swap_                    |
