# Phase 4: Database Design

**Project:** Addis Marketplace & Delivery Platform _(working title)_  
**Phase:** Phase 4 — Database Design  
**Target Engine:** PostgreSQL 15+  
**Date:** 2026-12-22

---

## 1. Design Standards

- **Primary Keys:** `UUID` (`gen_random_uuid()`) across all tables.
- **Money Representation:** Integer **santim** (`BIGINT`, 1 ETB = 100 santim) with `CHECK (... >= 0)` constraints—never floats or decimals for currency amounts.
- **Timestamps & Soft Deletes:** Every table includes `created_at`, `updated_at` (auto-updated via trigger), and `deleted_at` (`TIMESTAMPTZ NULL`).
- **Partial Unique Indexes:** Uniqueness rules use `WHERE deleted_at IS NULL` so soft-deleted users, listings, or carts do not block re-registration.
- **Row Ownership:** Every user-owned or tenant-owned table carries explicit ownership foreign keys (`user_id`, `owner_user_id`, `customer_id`, `seller_id`, `delivery_agent_id`, `reviewer_id`, `sender_id`) to enforce server-side authorization and prevent IDOR vulnerabilities.

---

## 2. Entity-Relationship Overview

```mermaid
erDiagram
    users ||--o{ user_roles : has
    roles ||--o{ user_roles : grants
    users ||--o| sellers : owns
    users ||--o{ addresses : owns
    users ||--o{ carts : owns
    users ||--o{ consents : records
    users ||--o{ notifications : receives
    users ||--o{ audit_logs : performs

    sellers ||--o{ products_and_services : lists
    categories ||--o{ products_and_services : classifies

    carts ||--o{ cart_items : contains
    products_and_services ||--o{ cart_items : referenced_by

    users ||--o{ orders : places
    sellers ||--o{ orders : fulfills
    addresses ||--o{ orders : delivers_to
    orders ||--o{ order_items : contains
    orders ||--o{ payments : paid_by
    orders ||--o| deliveries : shipped_via
    users ||--o{ deliveries : assigned_to
    orders ||--o{ reviews : rated_in
    orders ||--o{ messages : discussed_in
```

---

## 3. Migration & Verification Files

- **Up Migration:** [0001_initial_schema.up.sql](file:///f:/addis%20real%20state/db/migrations/0001_initial_schema.up.sql) (18 tables, constraints, partial indexes, `updated_at` triggers)
- **Down Migration (Rollback):** [0001_initial_schema.down.sql](file:///f:/addis%20real%20state/db/migrations/0001_initial_schema.down.sql)
- **Test Seed Data:** [0001_test_data.sql](file:///f:/addis%20real%20state/db/seeds/0001_test_data.sql)
- **Automated Verification Script:** [verify_migrations.mjs](file:///f:/addis%20real%20state/db/verify_migrations.mjs)

### Running Verification Locally

```bash
node db/verify_migrations.mjs
```
