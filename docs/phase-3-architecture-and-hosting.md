# Phase 3: Architecture and Hosting

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 3 — Architecture & Hosting  
**Status:** Draft for Review  
**Date:** 2026-12-22

---

## 1. Architecture Decision: Modular Monolith

For the MVP, we will build a **Modular Monolith** rather than microservices.

### Why a Modular Monolith First

- **Simpler & Faster to Ship:** One codebase, one deployment pipeline, and one database—avoiding distributed tracing, service meshes, and network-serialization overhead.
- **Cheaper to Host:** Runs comfortably on a single primary VM (plus a backup node) in Ethiopia without paying for multi-node container orchestration.
- **Easier to Secure:** Centralized authentication, rate-limiting, and ownership checks (`IDOR` prevention) in one process; internal modules communicate via strict in-process interfaces rather than exposed internal HTTP APIs.
- **Future-Proof:** Each domain (`auth`, `catalog`, `orders`, `payments`, `delivery`, `reviews`, `admin`) lives in its own isolated module folder with clear boundaries, making it straightforward to extract a module later only if scale demands it.

### Architecture Diagram

```mermaid
flowchart TB
    User["Customers, Sellers, Agents, Staff, Admins<br/>(Mobile-First PWA over 3G)"]

    subgraph ET_Primary["Primary Hosting — Addis Ababa, Ethiopia (Tier-3 DC / Local Cloud)"]
        Proxy["Nginx / Caddy Reverse Proxy<br/>(TLS, Gzip/Brotli, Rate Limiting)"]

        subgraph Monolith["Modular Monolith App Server (Docker + Auto-Restart)"]
            Auth["Auth & OTP Module"]
            Catalog["Listings & Search Module"]
            Orders["Orders Module"]
            Payments["Payments Module"]
            Delivery["Delivery Module"]
            Reviews["Reviews Module"]
            Admin["Admin & Audit Module"]
        end

        DB[("PostgreSQL Primary<br/>(ACID, WAL, Encrypted KYC Table)")]
        Cache[("Redis<br/>(OTP, Rate Limits, Job Queue)")]
        Storage[("Local Object Storage / MinIO<br/>(Compressed WebP Images & Encrypted KYC)")]
        Obs["Self-Hosted Monitoring & Logs<br/>(Healthchecks, Redacted JSON Logs, Umami)"]
    end

    subgraph ET_Local_Services["In-Country External Services (Ethiopia)"]
        SMS["Local SMS / OTP Gateway<br/>(Ethio Telecom / Local Aggregator)"]
        PayGW["Local Payment Gateway<br/>(Mobile Money / Bank API)"]
    end

    subgraph ET_Backup["Secondary Backup Location — Separate Facility in Ethiopia"]
        BackupNode["Backup Storage & Warm Standby<br/>(Encrypted pg_dump / WAL + Media Sync)"]
    end

    User -->|"HTTPS (3G-Optimized)"| Proxy
    Proxy --> Monolith
    Monolith --> DB
    Monolith --> Cache
    Monolith --> Storage
    Monolith --> Obs

    Auth -->|"Phone OTP"| SMS
    Payments <-->|"Payment + Signed Webhooks"| PayGW

    DB -->|"Automated Encrypted Backup"| BackupNode
    Storage -->|"Daily Sync"| BackupNode
```

---

## 2. Hosting Decision & Data Residency

### 2.1 Hosting Decision (In-Country)

- **Primary Hosting:** Deploy on an **in-country Ethiopian cloud or Tier-3 data center** in Addis Ababa (e.g., **Ethio Telecom Cloud / TeleCloud** or a local VPS/dedicated host inside **Raxio Ethiopia** / **Wingu.africa Addis Ababa**).
- **Data Residency Rule:** **100% of personally identifiable information (PII)**—including phone numbers, names, delivery addresses, KYC IDs, order records, and audit logs—must reside on servers physically located in Ethiopia.
- **Secondary Backup Location:** Provision a second storage/standby node at a **physically separate facility in Ethiopia** (e.g., a second local provider or secondary availability zone) so a single facility outage does not cause data loss.

### 2.2 Foreign Service Audit (Cross-Border Data Check)

Every external or SaaS tool was audited to prevent personal data from silently leaving Ethiopia:

| Function                | Foreign SaaS Risk                                                                    | MVP Decision (Keep Data Local)                                                                                                                                     |
| ----------------------- | ------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Analytics**           | Google Analytics / Mixpanel send user IPs and behavioral data abroad.                | **Self-host Umami or Plausible** (cookieless, no PII) on the local Ethiopian server.                                                                               |
| **Error Tracking**      | Cloud Sentry / Datadog can leak request payloads, phones, or IPs to foreign servers. | **Self-host GlitchTip** (or local structured logs with PII redaction) inside Ethiopia.                                                                             |
| **SMS / OTP**           | Foreign SMS APIs (e.g., Twilio) route Ethiopian phone numbers outside the country.   | Use a **local Ethiopian SMS aggregator / Ethio Telecom API** so phone numbers stay in-country.                                                                     |
| **Transactional Email** | Foreign email APIs (SendGrid/Postmark) process email addresses abroad.               | **Phone/OTP-first** for customers; if email is needed, use a local SMTP relay or obtain explicit cross-border consent (confirm with lawyer under Proc. 1321/2024). |
| **Maps & Location**     | Google Maps / Mapbox APIs send customer coordinates/addresses abroad.                | **No foreign map APIs in MVP.** Use structured Addis Ababa sub-city/woreda dropdowns + landmark text.                                                              |
| **CDN / Media**         | Foreign CDNs terminate TLS and cache traffic outside Ethiopia.                       | Serve compressed WebP images and static assets directly from **local Nginx** with aggressive browser caching (`Cache-Control`).                                    |

---

## 3. Designing for Power Cuts & Network Drops

1. **Facility Power & Uptime:** Select a Tier-3 local data center or TeleCloud tier backed by **dual UPS + backup diesel generators** (verify SLA ≥ 99.5%).
2. **Process Health Checks & Auto-Restart:**
   - Expose `/healthz` (process alive) and `/readyz` (PostgreSQL + Redis reachable).
   - Run containers with `restart: unless-stopped` (or `systemd` auto-restart) and configure Nginx upstream health checks so crashed workers recover automatically within seconds.
3. **Network-Drop & Duplicate-Action Protection:**
   - **Idempotency Keys:** All order creation and payment confirmation endpoints require an idempotency key so 3G retries never create duplicate orders or double charges.
   - **ACID Transactions:** Order state changes and payment updates run inside PostgreSQL transactions.
   - **Webhook Reconciliation Job:** A periodic local background job polls the payment gateway for any `Pending` payments older than 5 minutes in case a webhook was dropped during a network outage.
4. **Backup & Restore Discipline:**
   - **Database:** Automated encrypted `pg_dump` every 6 hours + continuous WAL archiving to the secondary Ethiopian backup location.
   - **Media & KYC:** Daily encrypted incremental sync (`rclone` / `restic`) to the secondary backup location.
   - **Restore Drill:** Automated weekly restore test to verify backups are actually usable.

---

## 4. Estimated Monthly Cost (MVP Baseline)

_Estimates are indicative for MVP launch volume (~100–500 orders/week) using local Ethiopian cloud/VPS pricing and local SMS rates. Confirm exact ETB quotes with chosen local providers._

| Line Item                        | Specification                                                         | Est. Monthly Cost (USD)   |
| -------------------------------- | --------------------------------------------------------------------- | ------------------------- |
| **Primary App + DB Server**      | 4 vCPU, 8 GB RAM, 160 GB NVMe SSD (Addis Ababa DC / TeleCloud)        | \$60 – \$120              |
| **Secondary Backup / Standby**   | 2 vCPU, 4 GB RAM, 200 GB encrypted backup storage (separate local DC) | \$30 – \$60               |
| **Local SMS / OTP Gateway**      | ~3,000–5,000 local SMS/month (OTP + order alerts)                     | \$25 – \$50               |
| **Domain, TLS & DNS**            | `.et` / `.com` domain + Let's Encrypt TLS (free)                      | \$2 – \$5                 |
| **Monitoring & Off-Box Logs**    | Self-hosted on primary/backup nodes (no foreign SaaS fee)             | \$0                       |
| **Total Estimated Monthly Cost** |                                                                       | **\$117 – \$235 / month** |

---

## 5. Phase 3 Completion Checklist

- [x] Modular monolith architecture selected and documented
- [x] Architecture diagram created
- [x] In-country Ethiopian hosting decision documented
- [x] Foreign services audited for cross-border personal data transfer
- [x] Power-cut and network-drop resilience + second backup location designed
- [x] Estimated monthly cost defined
