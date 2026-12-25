-- Migration: 0001_initial_schema.up.sql
-- Target: PostgreSQL 15+
-- Conventions:
--   - UUID primary keys (gen_random_uuid())
--   - Money stored as BIGINT integer santim (1 ETB = 100 santim), never floats
--   - Timestamps (created_at, updated_at) + soft deletes (deleted_at)
--   - Explicit row ownership columns + CHECK/FK/UNIQUE constraints

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 1. Users
CREATE TABLE users (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phone_e164      VARCHAR(20) NOT NULL,
    email           VARCHAR(255),
    full_name       VARCHAR(150) NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'active'
                    CHECK (status IN ('pending', 'active', 'suspended')),
    last_login_at   TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_users_phone_active ON users (phone_e164) WHERE deleted_at IS NULL;
CREATE UNIQUE INDEX uq_users_email_active ON users (LOWER(email)) WHERE email IS NOT NULL AND deleted_at IS NULL;
CREATE INDEX idx_users_status ON users (status) WHERE deleted_at IS NULL;

-- 2. Roles & User Roles (RBAC)
CREATE TABLE roles (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name            VARCHAR(32) NOT NULL
                    CHECK (name IN ('customer', 'seller', 'delivery_agent', 'support', 'admin')),
    description     TEXT,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_roles_name_active ON roles (name) WHERE deleted_at IS NULL;

CREATE TABLE user_roles (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    role_id         UUID NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
    assigned_by     UUID REFERENCES users(id) ON DELETE SET NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_user_roles_active ON user_roles (user_id, role_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_user_roles_user ON user_roles (user_id) WHERE deleted_at IS NULL;

-- 3. Sellers (owned by user_id)
CREATE TABLE sellers (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    business_name       VARCHAR(160) NOT NULL,
    kyc_document_ref    VARCHAR(255) NOT NULL,
    verification_status VARCHAR(20) NOT NULL DEFAULT 'pending'
                        CHECK (verification_status IN ('pending', 'approved', 'rejected', 'suspended')),
    verified_by         UUID REFERENCES users(id) ON DELETE SET NULL,
    verified_at         TIMESTAMPTZ,
    rating_avg          NUMERIC(3, 2) NOT NULL DEFAULT 0.00 CHECK (rating_avg >= 0 AND rating_avg <= 5),
    rating_count        INTEGER NOT NULL DEFAULT 0 CHECK (rating_count >= 0),
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at          TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_sellers_user_active ON sellers (user_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_sellers_verification ON sellers (verification_status) WHERE deleted_at IS NULL;

-- 4. Categories
CREATE TABLE categories (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_id       UUID REFERENCES categories(id) ON DELETE SET NULL,
    slug            VARCHAR(80) NOT NULL,
    name            VARCHAR(120) NOT NULL,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_categories_slug_active ON categories (slug) WHERE deleted_at IS NULL;
CREATE INDEX idx_categories_parent ON categories (parent_id) WHERE deleted_at IS NULL;

-- 5. Products and Services (owned by seller_id & owner_user_id)
CREATE TABLE products_and_services (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    seller_id       UUID NOT NULL REFERENCES sellers(id) ON DELETE RESTRICT,
    owner_user_id   UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    category_id     UUID NOT NULL REFERENCES categories(id) ON DELETE RESTRICT,
    listing_type    VARCHAR(16) NOT NULL DEFAULT 'product'
                    CHECK (listing_type IN ('product', 'service')),
    title           VARCHAR(180) NOT NULL,
    description     TEXT NOT NULL,
    price_santim    BIGINT NOT NULL CHECK (price_santim >= 0),
    currency        CHAR(3) NOT NULL DEFAULT 'ETB' CHECK (currency = 'ETB'),
    stock_qty       INTEGER NOT NULL DEFAULT 1 CHECK (stock_qty >= 0),
    area_name       VARCHAR(100) NOT NULL,
    media_urls      JSONB NOT NULL DEFAULT '[]'::jsonb,
    status          VARCHAR(20) NOT NULL DEFAULT 'active'
                    CHECK (status IN ('draft', 'active', 'paused', 'flagged', 'removed')),
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_listings_seller ON products_and_services (seller_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_listings_category_status ON products_and_services (category_id, status) WHERE deleted_at IS NULL;
CREATE INDEX idx_listings_area ON products_and_services (area_name) WHERE deleted_at IS NULL;
CREATE INDEX idx_listings_price ON products_and_services (price_santim) WHERE deleted_at IS NULL;

-- 6. Addresses (owned by user_id)
CREATE TABLE addresses (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    label           VARCHAR(60) NOT NULL DEFAULT 'Home',
    sub_city        VARCHAR(80) NOT NULL,
    woreda          VARCHAR(40),
    landmark_note   VARCHAR(255) NOT NULL,
    is_default      BOOLEAN NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_addresses_user ON addresses (user_id) WHERE deleted_at IS NULL;

-- 7. Carts & Cart Items (owned by user_id)
CREATE TABLE carts (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    seller_id       UUID REFERENCES sellers(id) ON DELETE SET NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'active'
                    CHECK (status IN ('active', 'converted', 'abandoned')),
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_carts_user_active ON carts (user_id) WHERE status = 'active' AND deleted_at IS NULL;

CREATE TABLE cart_items (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    cart_id             UUID NOT NULL REFERENCES carts(id) ON DELETE CASCADE,
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    product_service_id  UUID NOT NULL REFERENCES products_and_services(id) ON DELETE RESTRICT,
    quantity            INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_santim   BIGINT NOT NULL CHECK (unit_price_santim >= 0),
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at          TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_cart_item_unique ON cart_items (cart_id, product_service_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_cart_items_user ON cart_items (user_id) WHERE deleted_at IS NULL;

-- 8. Orders & Order Items (owned by customer_id, seller_id)
CREATE TABLE orders (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_number            VARCHAR(32) NOT NULL,
    customer_id             UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    seller_id               UUID NOT NULL REFERENCES sellers(id) ON DELETE RESTRICT,
    delivery_address_id     UUID NOT NULL REFERENCES addresses(id) ON DELETE RESTRICT,
    idempotency_key         VARCHAR(80) NOT NULL,
    status                  VARCHAR(24) NOT NULL DEFAULT 'pending'
                            CHECK (status IN ('pending', 'confirmed', 'ready', 'assigned', 'picked_up', 'in_transit', 'delivered', 'cancelled')),
    subtotal_santim         BIGINT NOT NULL CHECK (subtotal_santim >= 0),
    delivery_fee_santim     BIGINT NOT NULL CHECK (delivery_fee_santim >= 0),
    platform_fee_santim     BIGINT NOT NULL CHECK (platform_fee_santim >= 0),
    total_santim            BIGINT NOT NULL CHECK (total_santim >= 0),
    currency                CHAR(3) NOT NULL DEFAULT 'ETB' CHECK (currency = 'ETB'),
    customer_note           VARCHAR(300),
    cancelled_reason        VARCHAR(255),
    created_at              TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at              TIMESTAMPTZ,
    CONSTRAINT chk_orders_total_math CHECK (total_santim = subtotal_santim + delivery_fee_santim)
);

CREATE UNIQUE INDEX uq_orders_number_active ON orders (order_number) WHERE deleted_at IS NULL;
CREATE UNIQUE INDEX uq_orders_idempotency ON orders (customer_id, idempotency_key) WHERE deleted_at IS NULL;
CREATE INDEX idx_orders_customer ON orders (customer_id, created_at DESC) WHERE deleted_at IS NULL;
CREATE INDEX idx_orders_seller_status ON orders (seller_id, status) WHERE deleted_at IS NULL;

CREATE TABLE order_items (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id            UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_service_id  UUID NOT NULL REFERENCES products_and_services(id) ON DELETE RESTRICT,
    title_snapshot      VARCHAR(180) NOT NULL,
    quantity            INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_santim   BIGINT NOT NULL CHECK (unit_price_santim >= 0),
    line_total_santim   BIGINT NOT NULL CHECK (line_total_santim >= 0),
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at          TIMESTAMPTZ,
    CONSTRAINT chk_order_item_math CHECK (line_total_santim = quantity * unit_price_santim)
);

CREATE INDEX idx_order_items_order ON order_items (order_id) WHERE deleted_at IS NULL;

-- 9. Payments (owned by user_id & order_id)
CREATE TABLE payments (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id            UUID NOT NULL REFERENCES orders(id) ON DELETE RESTRICT,
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    method              VARCHAR(24) NOT NULL
                        CHECK (method IN ('mobile_money', 'bank_transfer', 'cod')),
    provider            VARCHAR(40) NOT NULL,
    gateway_tx_ref      VARCHAR(120),
    idempotency_key     VARCHAR(80) NOT NULL,
    amount_santim       BIGINT NOT NULL CHECK (amount_santim > 0),
    currency            CHAR(3) NOT NULL DEFAULT 'ETB' CHECK (currency = 'ETB'),
    status              VARCHAR(20) NOT NULL DEFAULT 'pending'
                        CHECK (status IN ('pending', 'paid', 'failed', 'refunded')),
    paid_at             TIMESTAMPTZ,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at          TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_payments_idempotency ON payments (user_id, idempotency_key) WHERE deleted_at IS NULL;
CREATE UNIQUE INDEX uq_payments_gateway_ref ON payments (provider, gateway_tx_ref) WHERE gateway_tx_ref IS NOT NULL AND deleted_at IS NULL;
CREATE INDEX idx_payments_order ON payments (order_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_payments_status ON payments (status) WHERE deleted_at IS NULL;

-- 10. Deliveries (owned by order_id & delivery_agent_id)
CREATE TABLE deliveries (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id            UUID NOT NULL REFERENCES orders(id) ON DELETE RESTRICT,
    delivery_agent_id   UUID REFERENCES users(id) ON DELETE RESTRICT,
    status              VARCHAR(20) NOT NULL DEFAULT 'pending'
                        CHECK (status IN ('pending', 'assigned', 'picked_up', 'in_transit', 'delivered', 'failed')),
    fee_santim          BIGINT NOT NULL CHECK (fee_santim >= 0),
    delivery_pin_hash   VARCHAR(128) NOT NULL,
    failure_reason      VARCHAR(255),
    assigned_at         TIMESTAMPTZ,
    picked_up_at        TIMESTAMPTZ,
    delivered_at        TIMESTAMPTZ,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at          TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_deliveries_order_active ON deliveries (order_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_deliveries_agent_status ON deliveries (delivery_agent_id, status) WHERE deleted_at IS NULL;

-- 11. Reviews (owned by reviewer_id)
CREATE TABLE reviews (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id            UUID NOT NULL REFERENCES orders(id) ON DELETE RESTRICT,
    reviewer_id         UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    seller_id           UUID NOT NULL REFERENCES sellers(id) ON DELETE RESTRICT,
    product_service_id  UUID NOT NULL REFERENCES products_and_services(id) ON DELETE RESTRICT,
    rating              SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment             TEXT,
    moderation_status   VARCHAR(20) NOT NULL DEFAULT 'published'
                        CHECK (moderation_status IN ('published', 'flagged', 'hidden', 'removed')),
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at          TIMESTAMPTZ
);

CREATE UNIQUE INDEX uq_reviews_order_reviewer ON reviews (order_id, reviewer_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_reviews_listing ON reviews (product_service_id, moderation_status) WHERE deleted_at IS NULL;
CREATE INDEX idx_reviews_seller ON reviews (seller_id) WHERE deleted_at IS NULL;

-- 12. Messages (order-scoped or support notes; owned by sender_id)
CREATE TABLE messages (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id        UUID REFERENCES orders(id) ON DELETE SET NULL,
    sender_id       UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    recipient_id    UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    body            TEXT NOT NULL,
    read_at         TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_messages_recipient ON messages (recipient_id, created_at DESC) WHERE deleted_at IS NULL;
CREATE INDEX idx_messages_order ON messages (order_id) WHERE deleted_at IS NULL;

-- 13. Notifications (owned by user_id)
CREATE TABLE notifications (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    channel         VARCHAR(16) NOT NULL CHECK (channel IN ('in_app', 'sms', 'email')),
    event_type      VARCHAR(60) NOT NULL,
    title           VARCHAR(140) NOT NULL,
    body            TEXT NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'queued'
                    CHECK (status IN ('queued', 'sent', 'failed', 'read')),
    read_at         TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_notifications_user ON notifications (user_id, status, created_at DESC) WHERE deleted_at IS NULL;

-- 14. Audit Logs (immutable operational trail)
CREATE TABLE audit_logs (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_id        UUID REFERENCES users(id) ON DELETE SET NULL,
    actor_role      VARCHAR(32) NOT NULL,
    action          VARCHAR(80) NOT NULL,
    target_table    VARCHAR(64) NOT NULL,
    target_id       UUID NOT NULL,
    reason          TEXT,
    metadata        JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_audit_logs_actor ON audit_logs (actor_id, created_at DESC);
CREATE INDEX idx_audit_logs_target ON audit_logs (target_table, target_id);

-- 15. Consents (Proclamation No. 1321/2024 consent ledger; owned by user_id)
CREATE TABLE consents (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    consent_type    VARCHAR(40) NOT NULL
                    CHECK (consent_type IN ('terms_and_privacy', 'seller_kyc', 'agent_kyc', 'marketing_sms')),
    policy_version  VARCHAR(32) NOT NULL,
    granted         BOOLEAN NOT NULL,
    ip_address      VARCHAR(45),
    granted_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    revoked_at      TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at      TIMESTAMPTZ
);

CREATE INDEX idx_consents_user_type ON consents (user_id, consent_type, granted_at DESC) WHERE deleted_at IS NULL;

-- Automatic updated_at trigger
CREATE OR REPLACE FUNCTION set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DO $$
DECLARE
    tbl TEXT;
BEGIN
    FOR tbl IN
        SELECT unnest(ARRAY[
            'users', 'roles', 'user_roles', 'sellers', 'categories',
            'products_and_services', 'addresses', 'carts', 'cart_items',
            'orders', 'order_items', 'payments', 'deliveries', 'reviews',
            'messages', 'notifications', 'audit_logs', 'consents'
        ])
    LOOP
        EXECUTE format(
            'CREATE TRIGGER trg_%I_updated_at BEFORE UPDATE ON %I FOR EACH ROW EXECUTE FUNCTION set_updated_at();',
            tbl, tbl
        );
    END LOOP;
END;
$$;
