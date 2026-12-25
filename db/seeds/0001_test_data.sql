-- Seed: 0001_test_data.sql
-- Loads representative test data across all 15+ tables (all money in integer santim).

-- Roles
INSERT INTO roles (id, name, description) VALUES
('10000000-0000-0000-0000-000000000001', 'customer', 'Marketplace buyer'),
('10000000-0000-0000-0000-000000000002', 'seller', 'Verified merchant or service provider'),
('10000000-0000-0000-0000-000000000003', 'delivery_agent', 'Verified courier'),
('10000000-0000-0000-0000-000000000004', 'support', 'Customer and order support staff'),
('10000000-0000-0000-0000-000000000005', 'admin', 'Platform administrator');

-- Users
INSERT INTO users (id, phone_e164, email, full_name, status) VALUES
('20000000-0000-0000-0000-000000000001', '+251911000001', 'abebe@example.et', 'Abebe Kebede', 'active'),
('20000000-0000-0000-0000-000000000002', '+251911000002', 'sara.shop@example.et', 'Sara Tadesse', 'active'),
('20000000-0000-0000-0000-000000000003', '+251911000003', NULL, 'Dawit Bekele', 'active'),
('20000000-0000-0000-0000-000000000004', '+251911000004', 'support@example.et', 'Mekdes Alemu', 'active'),
('20000000-0000-0000-0000-000000000005', '+251911000005', 'admin@example.et', 'Yonas Girma', 'active');

-- User Roles
INSERT INTO user_roles (id, user_id, role_id, assigned_by) VALUES
('30000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000005'),
('30000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000005'),
('30000000-0000-0000-0000-000000000003', '20000000-0000-0000-0000-000000000003', '10000000-0000-0000-0000-000000000003', '20000000-0000-0000-0000-000000000005'),
('30000000-0000-0000-0000-000000000004', '20000000-0000-0000-0000-000000000004', '10000000-0000-0000-0000-000000000004', '20000000-0000-0000-0000-000000000005'),
('30000000-0000-0000-0000-000000000005', '20000000-0000-0000-0000-000000000005', '10000000-0000-0000-0000-000000000005', '20000000-0000-0000-0000-000000000005');

-- Sellers
INSERT INTO sellers (id, user_id, business_name, kyc_document_ref, verification_status, verified_by, rating_avg, rating_count) VALUES
('40000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000002', 'Bole Home & Living', 'kyc/sellers/sara-id-001.enc', 'approved', '20000000-0000-0000-0000-000000000005', 5.00, 1);

-- Categories
INSERT INTO categories (id, slug, name) VALUES
('50000000-0000-0000-0000-000000000001', 'home-goods', 'Home Goods'),
('50000000-0000-0000-0000-000000000002', 'home-services', 'Home Services');

-- Products and Services (1500.00 ETB = 150000 santim)
INSERT INTO products_and_services (id, seller_id, owner_user_id, category_id, listing_type, title, description, price_santim, stock_qty, area_name, status) VALUES
('60000000-0000-0000-0000-000000000001', '40000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000002', '50000000-0000-0000-0000-000000000001', 'product', 'Electric Kettle 1.7L', 'Stainless steel fast-boil kettle', 150000, 12, 'Bole', 'active');

-- Addresses
INSERT INTO addresses (id, user_id, label, sub_city, woreda, landmark_note, is_default) VALUES
('70000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', 'Home', 'Bole', '03', 'Near Edna Mall, blue gate', TRUE);

-- Carts & Cart Items
INSERT INTO carts (id, user_id, seller_id, status) VALUES
('80000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', '40000000-0000-0000-0000-000000000001', 'converted');

INSERT INTO cart_items (id, cart_id, user_id, product_service_id, quantity, unit_price_santim) VALUES
('81000000-0000-0000-0000-000000000001', '80000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', '60000000-0000-0000-0000-000000000001', 1, 150000);

-- Orders & Order Items (1500.00 ETB + 150.00 ETB delivery = 1650.00 ETB = 165000 santim)
INSERT INTO orders (id, order_number, customer_id, seller_id, delivery_address_id, idempotency_key, status, subtotal_santim, delivery_fee_santim, platform_fee_santim, total_santim) VALUES
('90000000-0000-0000-0000-000000000001', 'ORD-2026-0001', '20000000-0000-0000-0000-000000000001', '40000000-0000-0000-0000-000000000001', '70000000-0000-0000-0000-000000000001', 'idem-ord-0001', 'delivered', 150000, 15000, 7500, 165000);

INSERT INTO order_items (id, order_id, product_service_id, title_snapshot, quantity, unit_price_santim, line_total_santim) VALUES
('91000000-0000-0000-0000-000000000001', '90000000-0000-0000-0000-000000000001', '60000000-0000-0000-0000-000000000001', 'Electric Kettle 1.7L', 1, 150000, 150000);

-- Payments
INSERT INTO payments (id, order_id, user_id, method, provider, gateway_tx_ref, idempotency_key, amount_santim, status) VALUES
('a0000000-0000-0000-0000-000000000001', '90000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', 'mobile_money', 'telebirr', 'TB-TX-998877', 'idem-pay-0001', 165000, 'paid');

-- Deliveries
INSERT INTO deliveries (id, order_id, delivery_agent_id, status, fee_santim, delivery_pin_hash) VALUES
('b0000000-0000-0000-0000-000000000001', '90000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000003', 'delivered', 15000, 'sha256:pin-hash-placeholder');

-- Reviews
INSERT INTO reviews (id, order_id, reviewer_id, seller_id, product_service_id, rating, comment) VALUES
('c0000000-0000-0000-0000-000000000001', '90000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', '40000000-0000-0000-0000-000000000001', '60000000-0000-0000-0000-000000000001', 5, 'Fast delivery in Bole and works great.');

-- Messages
INSERT INTO messages (id, order_id, sender_id, recipient_id, body) VALUES
('d0000000-0000-0000-0000-000000000001', '90000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000003', 'Please call when you reach Edna Mall.');

-- Notifications
INSERT INTO notifications (id, user_id, channel, event_type, title, body, status) VALUES
('e0000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', 'sms', 'order.delivered', 'Order Delivered', 'Your order ORD-2026-0001 has been delivered.', 'sent');

-- Audit Logs
INSERT INTO audit_logs (id, actor_id, actor_role, action, target_table, target_id, reason) VALUES
('f0000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000005', 'admin', 'seller.approved', 'sellers', '40000000-0000-0000-0000-000000000001', 'KYC verified');

-- Consents
INSERT INTO consents (id, user_id, consent_type, policy_version, granted, ip_address) VALUES
('01000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', 'terms_and_privacy', 'v1.0-draft', TRUE, '196.188.0.1');
