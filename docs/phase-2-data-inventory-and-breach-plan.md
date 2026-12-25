# Phase 2: Data Inventory, Threat Model & Breach-Response Plan

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 2 — Legal, Privacy & Threat Modelling  
**Status:** Draft — Pending Legal Counsel Review (Proclamation No. 1321/2024)  
**Date:** 2026-12-22

> [!IMPORTANT]
> **Legal Review Notice:** This document is an engineering and operational privacy baseline. A qualified Ethiopian lawyer **must** review the data inventory, consent language, legal policies, and exact breach-notification deadlines/authorities against **Ethiopia's Personal Data Protection Proclamation No. 1321/2024** before launch.

---

## 1. Personal Data Inventory & Minimization Map

We collect **only** the data strictly required to operate the MVP (account auth, order fulfillment, delivery handoff, payments, and fraud/KYC verification).

| Data Category                    | Specific Fields                                                | Roles Collected From                              | Purpose & Why Needed                                                      | Minimization & Consent Rule                                                                                 | Retention Period                                                            | Who Can Access                                                                  |
| -------------------------------- | -------------------------------------------------------------- | ------------------------------------------------- | ------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| **Phone Number**                 | Mobile number (`+251...`)                                      | All roles                                         | OTP login/auth, order updates, delivery coordination                      | Mandatory for auth; masked or shared only between active order parties                                      | Active account + 1 year after deletion (for fraud/audit)                    | User, Support (lookup), Seller/Agent (active order only)                        |
| **Email Address**                | Email (optional for customers if phone-first)                  | Customers (optional), Sellers, Staff, Admins      | Receipts, account recovery, admin/staff login                             | Optional for phone-OTP customers; explicit consent for any non-transactional emails                         | Active account + 1 year                                                     | User, Support, Admin                                                            |
| **Identity & Profile**           | Full name / business name                                      | All roles                                         | Display on orders, receipts, seller/agent profiles                        | First/display name only for customers; legal/business name for sellers & agents                             | Active account + 1 year                                                     | Public (seller display name), Order parties, Support, Admin                     |
| **Government / KYC ID**          | National ID / Kebele ID / Driver's License / Trade License     | **Sellers & Delivery Agents only**                | Verify identity, prevent fake sellers/agents, enable payouts              | **Never** collected from customers; collected only during seller/agent onboarding with explicit KYC consent | Duration of active partnership + legal/tax retention period                 | Admin (verification queue), encrypted at rest                                   |
| **Delivery Address & Landmarks** | Sub-city, woreda/area, street/building, landmark note          | Customers, Sellers (pickup)                       | Route delivery agents to pickup and drop-off points                       | No continuous background tracking; entered per order or saved by user choice                                | Order history + 1 year (or deleted on user request where legally permitted) | Customer, Assigned Seller, Assigned Delivery Agent (active order only), Support |
| **Location Data**                | Coarse area/neighborhood filter; optional pin at checkout      | Customers (search/checkout), Sellers (store area) | Filter listings by area; estimate delivery fee/zone                       | **No continuous GPS tracking in MVP**; coarse zone or user-submitted pin only                               | Session (search) / Order record (checkout)                                  | Search service, Assigned Agent (checkout pin)                                   |
| **Payment & Transaction Data**   | Payment method, gateway transaction ID, amount, payment status | Customers, Sellers, Delivery Agents               | Process payments, issue receipts, reconcile payouts & refunds             | **No raw card/PIN/wallet credentials stored**; handled by licensed payment gateway                          | 5–7 years (or per Ethiopian financial/tax law; confirm with lawyer)         | User (own receipts), Finance/Admin, Support (status only)                       |
| **Device & Security Logs**       | IP address, user agent, login timestamps, audit trail          | All roles                                         | Bot/brute-force prevention, account takeover detection, support audit log | Auto-collected for security/legitimate interest; no third-party ad trackers                                 | 90 days (security logs); 2 years (admin/support audit logs)                 | Security/Engineering, Admin                                                     |
| **Reviews & Order Notes**        | Star rating, review text, delivery instructions                | Customers                                         | Marketplace trust, delivery instructions                                  | Voluntary review; explicit notice that reviews are public                                                   | Public while listing/account active                                         | Public (reviews), Order parties (notes)                                         |

### Consent & Minimization Principles

1. **Unbundled, Clear Consent:** Sign-up separates mandatory Terms/Privacy acceptance from any optional marketing/notification opt-ins.
2. **KYC Isolation:** Government IDs are stored in a restricted, encrypted bucket separate from general profile tables, accessible only to authorized Admins during verification.
3. **Need-to-Know Order Masking:** Delivery agents and sellers lose access to customer phone/address details once the order reaches `Delivered` + dispute window closed (or via masked/expiring views).

---

## 2. Threat Model & Risk List

| ID      | Threat Category                 | Attack Vector / Scenario                                                                                                      | Likelihood | Impact   | MVP Mitigations                                                                                                                                                                                           | Residual Risk & Owner                                       |
| ------- | ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- | ---------- | -------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------- |
| **T-1** | **Account Takeover (ATO)**      | Credential stuffing, OTP interception/SIM swap, brute-force OTP guessing, stolen session tokens                               | High       | High     | Rate-limit OTP requests & verification attempts (e.g., max 5 tries / 15 min); short-lived OTPs (5 min); `HttpOnly`, `Secure`, `SameSite` session tokens; re-auth/OTP required for payout or phone changes | Medium — monitor failed OTP spikes (Engineering)            |
| **T-2** | **Fake Sellers & Ghost Agents** | Fraudsters register as sellers to collect prepayments for non-existent goods, or fake agents steal packages                   | High       | High     | Manual Admin approval required before listing/delivering; KYC ID + phone verification; hold seller payouts until delivery confirmation (4-digit PIN) + dispute window; new-seller listing/order caps      | Medium — manual review quality (Operations/Admin)           |
| **T-3** | **Payment Fraud**               | Fake payment confirmation webhooks, replay attacks, order amount tampering, COD order-and-refuse abuse                        | Medium     | High     | Verify payment gateway webhook signatures (HMAC) & server-side status check before marking `Paid`; compute order totals strictly server-side; limit concurrent unpaid COD orders per account              | Low-Medium — gateway webhook reliability (Engineering)      |
| **T-4** | **Bots, Scraping & Spam**       | Automated scraping of listings/prices, OTP SMS-pumping (cost attack), fake account/review spam                                | High       | Medium   | Per-IP and per-phone rate limiting on OTP/search/auth; CAPTCHA/turnstile challenge on suspicious bursts; reviews restricted to verified `Delivered` orders only                                           | Medium — SMS cost monitoring alerts (Engineering)           |
| **T-5** | **Data Leaks**                  | Exposed S3/object storage buckets (KYC IDs), SQL injection, IDOR (accessing another user's order/address), verbose error logs | Medium     | Critical | Private object storage with short-lived signed URLs for KYC IDs; parameterized queries/ORM; strict server-side ownership checks on every order/user endpoint; redact PII/tokens from logs                 | Low-Medium — pre-launch security/IDOR testing (Engineering) |
| **T-6** | **Insider Abuse**               | Support or Admin staff exporting user phone lists, viewing KYC IDs without cause, or issuing fraudulent refunds/approvals     | Medium     | High     | Least-privilege RBAC (`Support` cannot bulk-export users or view raw KYC docs unless needed); immutable audit log for all status changes, refunds, and approvals; alert on unusual lookup volume          | Medium — periodic audit log review (Admin/Owner)            |

---

## 3. Breach-Response Plan

### 3.1 Severity Classification

- **Sev-1 (Critical):** Confirmed or suspected unauthorized access/exfiltration of PII (phones, addresses, KYC IDs), payment tampering, or admin account compromise.
- **Sev-2 (High):** Service-wide outage, brute-force/SMS-pumping attack, or isolated unauthorized access to a single account.
- **Sev-3 (Low/Medium):** Contained vulnerability with no evidence of exploitation.

### 3.2 Response Phases

1. **Detect & Triage (0–2 Hours)**
   - Triggered by monitoring alerts, support reports, or security researchers.
   - Incident Lead (Engineering Lead + Product Owner) assesses scope: what data, how many users, and whether the breach is ongoing.
2. **Contain & Eradicate (2–6 Hours)**
   - Revoke compromised API keys, sessions, or admin accounts.
   - Block malicious IPs/accounts, disable affected endpoints or storage buckets, and preserve forensic logs (do **not** delete logs).
   - Patch the root cause before restoring affected services.
3. **Assess Legal Notification (Within 24 Hours — Target 72-Hour Window)**
   - Determine whether personal data was exposed and poses risk to data subjects.
   - **Regulatory Notification:** Current summaries of **Proclamation No. 1321/2024** reference a **72-hour** breach-notification expectation to the Ethiopian Data Protection Authority/Commission. **Confirm the exact statutory deadline, authority contact, and exemption criteria with legal counsel** and keep their contact details below.
   - **Affected User Notification:** If high risk to users (e.g., KYC IDs or phones exposed), notify affected users promptly via SMS/email with clear protective steps.
4. **Post-Incident Review (Within 5 Business Days)**
   - Document timeline, root cause, data impacted, and preventive action items; update the Threat Model.

### 3.3 Notification Checklist (Template)

- Date and time breach was discovered and contained.
- Nature of the breach and categories/approximate number of affected individuals and records.
- Likely consequences of the breach.
- Measures taken or proposed to address the breach and mitigate harm.
- Point of contact for the Data Protection Authority and affected users.

### 3.4 Emergency Contacts (To Be Filled Before Launch)

| Role                            | Name                            | Contact                   |
| ------------------------------- | ------------------------------- | ------------------------- |
| **Incident Lead (Engineering)** | _Pending_                       | _Phone / Email_           |
| **Product Owner / DPO**         | _Pending_                       | _Phone / Email_           |
| **External Legal Counsel**      | _Pending_                       | _Phone / Email_           |
| **Data Protection Authority**   | _Confirm under Proc. 1321/2024_ | _Official Portal / Email_ |
