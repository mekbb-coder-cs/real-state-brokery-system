# Phase 1: Requirements and Scope — MVP Scope Document

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 1 — Requirements & Scope  
**Status:** Draft — Pending Stakeholder Sign-Off  
**Date:** 2026-12-22

---

## 1. Purpose & Overview

This document defines the user stories, first-release (MVP) boundaries, "Later" (post-MVP) backlog, budget, timeline, and measurable success criteria for the platform.  
**Phase 1 is complete when:** this scope document is signed off by the project owner, and all features outside the MVP are explicitly parked on the [Later List](#5-later-list-out-of-scope-for-mvp).

---

## 2. User Roles & User Stories

### 2.1 Customers

| ID      | User Story                                                                                                                                                                            | Acceptance Criteria                                                                                                                                                              |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **C-1** | As a **customer**, I want to sign up and log in using my phone number or email with OTP verification, so that I can securely access my account without remembering complex passwords. | User can register with phone/email, receive a one-time code, verify within 5 minutes, and remain logged in across sessions.                                                      |
| **C-2** | As a **customer**, I want to browse and search listings by keyword, category, price range, and location, so that I can quickly find what I need.                                      | Search returns relevant active listings in < 1s; filters can be combined and cleared; empty states suggest broadening filters.                                                   |
| **C-3** | As a **customer**, I want to view listing details (photos, price, description, seller rating, availability), so that I can make an informed purchase decision.                        | Detail page loads compressed images lazily, shows clear price/currency, seller name/rating, and an "Order" action.                                                               |
| **C-4** | As a **customer**, I want to place an order and choose a payment method, so that I can complete my purchase smoothly.                                                                 | Customer enters delivery address/landmark, reviews order total + delivery fee, selects payment (online/mobile money or Cash on Delivery), and receives an order confirmation ID. |
| **C-5** | As a **customer**, I want to view my order's delivery status in real time via clear milestones, so that I know when to expect my delivery.                                            | Order detail page displays current status (`Pending` → `Confirmed` → `Assigned` → `Picked Up` → `In Transit` → `Delivered` / `Cancelled`) with timestamps.                       |
| **C-6** | As a **customer**, I want to leave a star rating and written review after my order is delivered, so that I can share feedback and help other buyers.                                  | Review form is unlocked only for `Delivered` orders; 1 review per order; rating (1–5) updates the listing/seller average.                                                        |

### 2.2 Sellers

| ID      | User Story                                                                                                                                                   | Acceptance Criteria                                                                                                                                                   |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **S-1** | As a **seller**, I want to register a seller account and submit basic verification details, so that I can be approved to list on the platform.               | Seller submits business/contact info; account starts in `Pending Approval` state and cannot publish listings until approved by an admin.                              |
| **S-2** | As a **seller**, I want to create, edit, pause, and delete listings with photos, price, category, and stock/availability, so that my catalog stays accurate. | Seller can upload up to 5 photos (auto-compressed), set price and stock count, and toggle listing visibility (`Active` / `Paused`).                                   |
| **S-3** | As a **seller**, I want to view incoming orders and mark them as confirmed/ready for pickup, so that delivery agents know when to collect items.             | Seller sees a list of new orders with item details and customer delivery area, and can update status to `Confirmed` / `Ready for Pickup` or `Rejected` (with reason). |
| **S-4** | As a **seller**, I want to see a summary of my completed orders and earnings, so that I can track my sales performance.                                      | Seller dashboard shows total orders, completed order count, and gross/net earnings for a selected date range.                                                         |

### 2.3 Delivery Agents

| ID      | User Story                                                                                                                                                                                      | Acceptance Criteria                                                                                                                                        |
| ------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **D-1** | As a **delivery agent**, I want to onboard with my ID and vehicle/contact details, so that admins can verify and activate me for deliveries.                                                    | Agent submits profile & contact info; status remains `Pending` until admin approval.                                                                       |
| **D-2** | As a **delivery agent**, I want to view assigned or available delivery jobs with pickup and drop-off details, so that I can plan my route.                                                      | Agent sees pickup address/seller phone, drop-off landmark/customer phone, and order reference.                                                             |
| **D-3** | As a **delivery agent**, I want to update delivery status at each handoff (`Picked Up`, `In Transit`, `Delivered`, `Failed`), so that customers, sellers, and support have accurate visibility. | Each status transition records a timestamp; `Delivered` requires confirmation (e.g., 4-digit delivery PIN or photo/note); `Failed` requires a reason code. |
| **D-4** | As a **delivery agent**, I want to view my completed deliveries and payout summary, so that I can verify my earnings.                                                                           | Agent sees a list of completed jobs and total delivery fees earned per day/week.                                                                           |

### 2.4 Support Staff

| ID       | User Story                                                                                                                                                                       | Acceptance Criteria                                                                           |
| -------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| **SU-1** | As a **support staff member**, I want to search users and orders by ID, phone number, or name, so that I can quickly assist callers/customers.                                   | Lookup returns user profile, order history, payment state, and delivery timeline in one view. |
| **SU-2** | As a **support staff member**, I want to cancel an order, trigger a refund/manual adjustment note, or reassign a delivery agent, so that I can resolve stuck or disputed orders. | Actions require a reason note and are recorded in an immutable audit log.                     |
| **SU-3** | As a **support staff member**, I want to flag or hide abusive listings and reviews, so that the marketplace remains safe and trustworthy.                                        | Support can hide a flagged listing/review pending admin review, with reason logged.           |

### 2.5 Admins

| ID      | User Story                                                                                                                                                         | Acceptance Criteria                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ |
| **A-1** | As an **admin**, I want to approve, reject, or suspend sellers and delivery agents, so that only trusted participants operate on the platform.                     | Admin can filter pending applications, inspect submitted details, and change account status with an optional reason.     |
| **A-2** | As an **admin**, I want to manage categories, platform commission/delivery fee rules, and staff roles, so that operations match business policy.                   | Admin can create/rename categories, set default fee/commission percentages, and grant/revoke `Support` or `Admin` roles. |
| **A-3** | As an **admin**, I want to moderate flagged listings and reviews, so that policy violations are permanently removed or restored.                                   | Moderation queue lists flagged items with reporter notes and one-click `Approve` or `Remove` actions.                    |
| **A-4** | As an **admin**, I want to view a platform overview dashboard (orders/week, GMV, active sellers/agents, failed deliveries), so that I can monitor business health. | Dashboard displays key counts and trends for the last 7/30 days without manual database queries.                         |

---

## 3. First Release (MVP) Definition

The MVP will be delivered as a **mobile-first responsive web application (PWA-ready)** so all roles can access it on low-end Android devices and 3G networks without app-store friction.

| MVP Module                | In-Scope Capabilities                                                                                                                                                                                         |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1. Sign-Up & Auth**     | Phone/email registration, OTP verification, role-based access control (`Customer`, `Seller`, `Delivery Agent`, `Support`, `Admin`), session management.                                                       |
| **2. Listings**           | Seller CRUD for listings, up to 5 compressed images per listing, category assignment, price, stock/availability toggle, admin/support moderation status.                                                      |
| **3. Search & Discovery** | Keyword search, filter by category, price range, and area/neighborhood, sort by newest/price/rating, paginated results.                                                                                       |
| **4. Orders**             | Single-seller or simple checkout flow, delivery address + landmark, order lifecycle (`Pending` → `Confirmed` → `Ready` → `Assigned` → `Picked Up` → `In Transit` → `Delivered` / `Cancelled`), order history. |
| **5. Payment**            | Integration with 1 primary local/mobile-money payment gateway + Cash on Delivery (COD) option, payment status tracking (`Unpaid`, `Paid`, `Failed`, `Refunded`), digital order receipt.                       |
| **6. Delivery Status**    | Admin/auto-assignment of delivery agent, milestone-based status updates by agent, 4-digit delivery confirmation PIN, visible timeline for customer, seller, and support.                                      |
| **7. Reviews**            | Post-delivery 1–5 star rating and text review (1 per completed order), aggregated average rating displayed on listings and seller profiles.                                                                   |
| **8. Admin Panel**        | Seller & agent approval queue, user/order lookup, listing/review moderation queue, category & fee configuration, basic KPI summary dashboard, audit log for support/admin actions.                            |

---

## 4. Budget, Timeline, and Success Numbers

### 4.1 Estimated MVP Budget (Baseline)

_Assumes a lean 10-week build using a small cross-functional team (or equivalent contractor/internal allocation)._

| Category                                | Scope / Assumptions                                                                  | Estimated Cost (USD)    |
| --------------------------------------- | ------------------------------------------------------------------------------------ | ----------------------- |
| **Product Design & UX**                 | Wireframes, mobile-first UI kit, 3G-lightweight assets                               | \$2,500 – \$4,000       |
| **Engineering (Backend + Frontend)**    | Auth, catalog/search, orders, payment gateway, delivery & admin panel (10 weeks)     | \$12,000 – \$18,000     |
| **QA & 3G Performance Testing**         | Functional testing, payment sandbox/live checks, throttled 3G/low-end device testing | \$1,500 – \$2,500       |
| **Infrastructure & 3rd-Party Services** | Cloud hosting, managed DB, object storage/CDN, SMS/OTP gateway (first 3 months)      | \$500 – \$1,000         |
| **Contingency (15%)**                   | Buffer for payment gateway certification or scope clarifications                     | \$2,500 – \$3,800       |
| **Total MVP Budget**                    |                                                                                      | **\$19,000 – \$29,300** |

### 4.2 MVP Timeline (10 Weeks)

| Weeks         | Milestone                       | Key Deliverables                                                             |
| ------------- | ------------------------------- | ---------------------------------------------------------------------------- |
| **Week 1**    | Phase 1 Sign-Off & Architecture | Signed-off scope, data model, API contract, UI wireframes                    |
| **Weeks 2–3** | Foundation & Auth               | Repo setup, DB schema, OTP sign-up/login, RBAC, Admin user approval          |
| **Weeks 4–5** | Listings & Search               | Seller listing CRUD, image compression/CDN, search & filters                 |
| **Weeks 6–7** | Orders, Payments & Delivery     | Checkout, payment gateway + COD, delivery agent workflow & status milestones |
| **Week 8**    | Reviews, Support & Admin Panel  | Post-delivery reviews, support order lookup/actions, admin KPI dashboard     |
| **Week 9**    | QA, Security & 3G Optimization  | End-to-end testing, bundle/image optimization, throttled 3G load testing     |
| **Week 10**   | Pilot / Soft Launch             | Production deploy, onboard initial sellers & delivery agents, monitor KPIs   |

### 4.3 Success Numbers (KPIs & Non-Functional Targets)

#### Business & Adoption Targets (First 30 Days Post-Launch)

- **Order Volume:** ≥ **100 completed orders/week** by Week 4 post-launch.
- **Supply & Fleet:** ≥ **30 active verified sellers** and ≥ **15 active delivery agents**.
- **Order Completion Rate:** ≥ **90%** of confirmed orders successfully delivered.
- **Support / Dispute Rate:** < **5%** of orders requiring manual support intervention.

#### Performance & Reliability Targets (3G-First)

- **Page Load Time on 3G:**
  - First Contentful Paint (FCP): ≤ **2.5 seconds** on throttled 3G (750 kbps down, 300 ms RTT).
  - Time to Interactive (TTI) / Full usable load: ≤ **4.0 seconds** on throttled 3G.
- **Payload Budget:** Initial JS bundle ≤ **150 KB gzipped**; listing images served in WebP/AVIF with lazy loading.
- **API Latency:** Search and listing endpoints < **500 ms** p95 server response time.
- **Reliability:** ≥ **99.5%** uptime; **0** unreconciled payment-to-order state mismatches.

---

## 5. "Later" List (Out of Scope for MVP)

All items below are explicitly deferred to **Post-MVP (Release 2+)** so the first release stays on budget and on schedule:

1. **Real-time GPS Map Tracking:** Live moving pins via WebSockets/map SDKs (MVP uses milestone status updates).
2. **In-App Chat & Calling:** Real-time buyer–seller–agent messaging or VoIP (MVP uses masked/displayed phone contact and order notes).
3. **Native Mobile Apps (iOS / Android):** Separate Play Store / App Store binaries for customers, sellers, and agents (MVP is a mobile-first web app/PWA).
4. **Promotions, Coupons & Loyalty:** Discount codes, referral bonuses, wallet credits, flash sales, and loyalty tiers.
5. **AI / Personalized Recommendations:** ML-based search ranking, "similar items", or automated dynamic pricing.
6. **Multi-Vendor Cart Splitting:** Single checkout across multiple sellers with split shipments (MVP uses single-seller checkout per order).
7. **Automated Payouts & Tax/Accounting Suite:** Instant automated bank disbursements, invoicing/VAT automation (MVP tracks balances for scheduled manual/batch settlement).
8. **Multi-Currency & International Shipping:** Cross-border logistics and FX conversion.
9. **Advanced Helpdesk & SLA Routing:** Full ticketing system with automated escalation rules (MVP uses direct order lookup + audit log).

---

## 6. Sign-Off

By signing below, stakeholders agree that the **MVP Scope (Section 3)**, **Budget & Timeline (Section 4)**, and **Later List (Section 5)** represent the complete, approved baseline for Phase 1. Any additions to the MVP after sign-off require a formal scope change trade-off against timeline or budget.

| Role                         | Name      | Status     | Date         |
| ---------------------------- | --------- | ---------- | ------------ |
| **Product Owner / Sponsor**  | _Pending_ | ☐ Approved | _YYYY-MM-DD_ |
| **Engineering Lead**         | _Pending_ | ☐ Approved | _YYYY-MM-DD_ |
| **Design / Operations Lead** | _Pending_ | ☐ Approved | _YYYY-MM-DD_ |
