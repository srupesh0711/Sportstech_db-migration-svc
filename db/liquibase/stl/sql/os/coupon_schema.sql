

CREATE TABLE "os_discount_coupon_batch" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "created_by" varchar NULL,
    "created_date" timestamp NULL,
    "last_modified_by" varchar NULL,
    "last_modified_date" timestamp NULL,
    "version" int4 NULL,
    "name" varchar NULL,
    "start_time" timestamp NULL,
    "end_time" timestamp NULL,
    "activated" boolean NULL,
    "code_prefix" varchar NULL,
    "code_suffix" varchar NULL,
    "fixed_code" bool NULL,
    "fixed_code_value" varchar NULL,
    "charset_id" int8 NULL,
    "custom_charset" text NULL,
    "coupon_length" int8 NULL,
    "no_of_coupons" int8 NULL,
    "max_redemption" int8 NULL,
    "coupon_type" varchar NULL,
    "combination_allowed" boolean NULL,
    "discount_cap" int8 NULL,
    "condition_id" int8 NULL
);

CREATE TABLE "os_coupon_batch_charset_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL,
    "charset" text NULL
);

CREATE TABLE "os_cb_charset_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_coupon_type_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL
);

CREATE TABLE "os_ct_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_coupon_discount_amount" (
    "coupon_batch_id" int8 NULL,
    "discount_amt" numeric(12,2) NULL,
    "discount_currency" varchar NULL
);

CREATE TABLE "os_discount_coupon" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "created_by" varchar NULL,
    "created_date" timestamp NULL,
    "last_modified_by" varchar NULL,
    "last_modified_date" timestamp NULL,
    "version" int4 NULL,
    "coupon_batch_id" int8 NULL,
    "redeem_count" int8 NULL,
    "code" varchar UNIQUE
);

CREATE TABLE "os_coupon_redemption" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "created_by" varchar NULL,
    "created_date" timestamp NULL,
    "last_modified_by" varchar NULL,
    "last_modified_date" timestamp NULL,
    "version" int4 NULL,
    "coupon_code" varchar NULL,
    "user_id" int8 NULL,
    "user_email" varchar NULL,
    "order_id" int8 NULL
);

CREATE TABLE "os_coupon_batch_condition" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "created_by" varchar NULL,
    "created_date" timestamp NULL,
    "last_modified_by" varchar NULL,
    "last_modified_date" timestamp NULL,
    "version" int4 NULL,
    "customer_segment" varchar NULL,
    "product_price" varchar NULL,
    "scope" varchar NULL,
    "product_restriction" varchar NULL,
    "category_restriction" varchar NULL,
    "channel_restriction" varchar NULL
);

CREATE TABLE "os_cb_sales_channel" (
    "condition_id" int8 NULL,
    "channel" varchar NULL
);

CREATE TABLE "os_cb_customer_segment_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL
);

CREATE TABLE "os_cb_cus_seg_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_cb_product_price_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL
);

CREATE TABLE "os_cb_prod_price_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_cb_scope_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL
);

CREATE TABLE "os_cb_scope_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_cb_restriction_type_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL
);

CREATE TABLE "os_cb_restriction_type_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_cb_product_restiction_list" (
    "condition_id" int8 NULL,
    "sku_id" int8 NULL
);

CREATE TABLE "os_cb_category_restiction_list" (
    "condition_id" int8 NULL,
    "category_id" int8 NULL
);

CREATE TABLE "os_cb_combination_list" (
    "coupon_batch_id_a" int8 NULL,
    "coupon_batch_id_b" int8 NULL
);

CREATE TABLE "os_cb_rule_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL,
    "type" varchar NULL,
    "value_type" varchar NULL
);

CREATE TABLE "os_cb_rule_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_cb_rule_op_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar NULL,
    "index" int4 NULL,
    "rule_id" int8 NULL,
    "list_value" boolean NULL
);

CREATE TABLE "os_cb_rule_op_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

CREATE TABLE "os_cb_rule" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "condition_id" int8 NULL,
    "rule_enum_id" int8 NULL,
    "operation_id" int8 NULL,
    "value" varchar NULL
);

CREATE TABLE "os_cb_rule_value" (
    "rule_id" int8 NULL,
    "value" varchar NULL
);

CREATE TABLE "os_cb_sales_channel_enum" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "value" varchar UNIQUE,
    "index" int4 NULL
);

CREATE TABLE "os_cb_sal_ch_name_tln" (
    "enum_id" int8 NULL,
    "translation_id" int8 NULL
);

-- =====================================================
-- INTERNAL FOREIGN KEY CONSTRAINTS (Safe to add immediately)
-- =====================================================

-- Core coupon system internal relationships
ALTER TABLE "os_discount_coupon_batch" ADD FOREIGN KEY ("charset_id") REFERENCES "os_coupon_batch_charset_enum" ("id") ON DELETE SET NULL;
ALTER TABLE "os_discount_coupon_batch" ADD FOREIGN KEY ("coupon_type") REFERENCES "os_coupon_type_enum" ("value") ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE "os_discount_coupon_batch" ADD FOREIGN KEY ("condition_id") REFERENCES "os_coupon_batch_condition" ("id") ON DELETE CASCADE;

-- Coupon and redemption relationships
ALTER TABLE "os_coupon_discount_amount" ADD FOREIGN KEY ("coupon_batch_id") REFERENCES "os_discount_coupon_batch" ("id") ON DELETE CASCADE;
ALTER TABLE "os_discount_coupon" ADD FOREIGN KEY ("coupon_batch_id") REFERENCES "os_discount_coupon_batch" ("id") ON DELETE CASCADE;
ALTER TABLE "os_coupon_redemption" ADD FOREIGN KEY ("coupon_code") REFERENCES "os_discount_coupon" ("code") ON DELETE CASCADE;

-- Condition system relationships
ALTER TABLE "os_cb_sales_channel" ADD FOREIGN KEY ("condition_id") REFERENCES "os_coupon_batch_condition" ("id") ON DELETE CASCADE;
ALTER TABLE "os_coupon_batch_condition" ADD FOREIGN KEY ("customer_segment") REFERENCES "os_cb_customer_segment_enum" ("value") ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE "os_coupon_batch_condition" ADD FOREIGN KEY ("product_price") REFERENCES "os_cb_product_price_enum" ("value") ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE "os_coupon_batch_condition" ADD FOREIGN KEY ("scope") REFERENCES "os_cb_scope_enum" ("value") ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE "os_coupon_batch_condition" ADD FOREIGN KEY ("product_restriction") REFERENCES "os_cb_restriction_type_enum" ("value") ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE "os_coupon_batch_condition" ADD FOREIGN KEY ("category_restriction") REFERENCES "os_cb_restriction_type_enum" ("value") ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE "os_coupon_batch_condition" ADD FOREIGN KEY ("channel_restriction") REFERENCES "os_cb_restriction_type_enum" ("value") ON DELETE SET NULL ON UPDATE CASCADE;

-- Restriction lists
ALTER TABLE "os_cb_category_restiction_list" ADD FOREIGN KEY ("condition_id") REFERENCES "os_coupon_batch_condition" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_product_restiction_list" ADD FOREIGN KEY ("condition_id") REFERENCES "os_coupon_batch_condition" ("id") ON DELETE CASCADE;

-- Combination logic
ALTER TABLE "os_cb_combination_list" ADD FOREIGN KEY ("coupon_batch_id_b") REFERENCES "os_discount_coupon_batch" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_combination_list" ADD FOREIGN KEY ("coupon_batch_id_a") REFERENCES "os_discount_coupon_batch" ("id") ON DELETE CASCADE;

-- Rule system
ALTER TABLE "os_cb_rule_op_enum" ADD FOREIGN KEY ("rule_id") REFERENCES "os_cb_rule_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_rule" ADD FOREIGN KEY ("condition_id") REFERENCES "os_coupon_batch_condition" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_rule" ADD FOREIGN KEY ("rule_enum_id") REFERENCES "os_cb_rule_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_rule" ADD FOREIGN KEY ("operation_id") REFERENCES "os_cb_rule_op_enum" ("id") ON DELETE SET NULL;
ALTER TABLE "os_cb_rule_value" ADD FOREIGN KEY ("rule_id") REFERENCES "os_cb_rule" ("id") ON DELETE CASCADE;

-- Sales channel enum relationships
ALTER TABLE "os_cb_sales_channel" ADD FOREIGN KEY ("channel") REFERENCES "os_cb_sales_channel_enum" ("value") ON DELETE CASCADE ON UPDATE CASCADE;

-- 1. COUPON CODE LOOKUP (Most Critical)
-- This will be heavily queried during checkout/redemption
CREATE UNIQUE INDEX idx_discount_coupon_code ON "os_discount_coupon" ("code") WHERE "code" IS NOT NULL;

-- 2. ACTIVE COUPON BATCH LOOKUP
-- Finding active coupons by date range and status
CREATE INDEX idx_coupon_batch_active_period ON "os_discount_coupon_batch" ("activated", "start_time", "end_time") WHERE "activated" = true;
CREATE INDEX idx_coupon_batch_dates ON "os_discount_coupon_batch" ("start_time", "end_time");

-- 3. USER REDEMPTION HISTORY
-- Frequently queried for user's coupon usage history
CREATE INDEX idx_coupon_redemption_user ON "os_coupon_redemption" ("user_id", "created_date");
CREATE INDEX idx_coupon_redemption_email ON "os_coupon_redemption" ("user_email", "created_date");

-- 4. ORDER REDEMPTION LOOKUP
-- Finding coupons used in specific orders
CREATE INDEX idx_coupon_redemption_order ON "os_coupon_redemption" ("order_id");

-- **FOREIGN KEY INDEXES**
-- These improve JOIN performance significantly

-- Core entity relationships
CREATE INDEX idx_coupon_batch_charset_id ON "os_discount_coupon_batch" ("charset_id");
CREATE INDEX idx_discount_coupon_batch_id ON "os_discount_coupon" ("coupon_batch_id");
CREATE INDEX idx_coupon_redemption_coupon_code ON "os_coupon_redemption" ("coupon_code");
CREATE INDEX idx_coupon_discount_amount_batch_id ON "os_coupon_discount_amount" ("coupon_batch_id");

-- Condition relationships
CREATE INDEX idx_coupon_batch_condition_id ON "os_discount_coupon_batch" ("condition_id");
CREATE INDEX idx_cb_sales_channel_condition_id ON "os_cb_sales_channel" ("condition_id");
CREATE INDEX idx_cb_product_restriction_condition_id ON "os_cb_product_restiction_list" ("condition_id");
CREATE INDEX idx_cb_category_restriction_condition_id ON "os_cb_category_restiction_list" ("condition_id");

-- Rule system indexes
CREATE INDEX idx_cb_rule_condition_id ON "os_cb_rule" ("condition_id");
CREATE INDEX idx_cb_rule_enum_id ON "os_cb_rule" ("rule_enum_id");
CREATE INDEX idx_cb_rule_operation_id ON "os_cb_rule" ("operation_id");
CREATE INDEX idx_cb_rule_value_rule_id ON "os_cb_rule_value" ("rule_id");
CREATE INDEX idx_cb_rule_op_enum_rule_id ON "os_cb_rule_op_enum" ("rule_id");

-- Translation table indexes
CREATE INDEX idx_cb_charset_name_tln_enum_id ON "os_cb_charset_name_tln" ("enum_id");
CREATE INDEX idx_cb_charset_name_tln_id ON "os_cb_charset_name_tln" ("translation_id");

CREATE INDEX idx_ct_name_tln_enum_id ON "os_ct_name_tln" ("enum_id");
CREATE INDEX idx_ct_name_tln_id ON "os_ct_name_tln" ("translation_id");

CREATE INDEX idx_cb_cus_seg_name_tln_enum_id ON "os_cb_cus_seg_name_tln" ("enum_id");
CREATE INDEX idx_cb_cus_seg_name_tln_id ON "os_cb_cus_seg_name_tln" ("translation_id");

CREATE INDEX idx_cb_prod_price_name_tln_enum_id ON "os_cb_prod_price_name_tln" ("enum_id");
CREATE INDEX idx_cb_prod_price_name_tln_id ON "os_cb_prod_price_name_tln" ("translation_id");

CREATE INDEX idx_cb_scope_name_tln_enum_id ON "os_cb_scope_name_tln" ("enum_id");
CREATE INDEX idx_cb_scope_name_tln_id ON "os_cb_scope_name_tln" ("translation_id");

CREATE INDEX idx_cb_restriction_type_name_tln_enum_id ON "os_cb_restriction_type_name_tln" ("enum_id");
CREATE INDEX idx_cb_restriction_type_name_tln_id ON "os_cb_restriction_type_name_tln" ("translation_id");

CREATE INDEX idx_cb_sal_ch_name_tln_enum_id ON "os_cb_sal_ch_name_tln" ("enum_id");
CREATE INDEX idx_cb_sal_ch_name_tln_id ON "os_cb_sal_ch_name_tln" ("translation_id");

CREATE INDEX idx_cb_rule_name_tln_enum_id ON "os_cb_rule_name_tln" ("enum_id");
CREATE INDEX idx_cb_rule_name_tln_id ON "os_cb_rule_name_tln" ("translation_id");

CREATE INDEX idx_cb_rule_op_name_tln_enum_id ON "os_cb_rule_op_name_tln" ("enum_id");
CREATE INDEX idx_cb_rule_op_name_tln_id ON "os_cb_rule_op_name_tln" ("translation_id");


-- **BUSINESS LOGIC INDEXES**
-- These support common business queries

-- 5. COUPON USAGE TRACKING
-- For checking redemption limits and usage patterns
CREATE INDEX idx_discount_coupon_redeem_count ON "os_discount_coupon" ("coupon_batch_id", "redeem_count");

-- 6. COMBINATION LOGIC
-- For checking if coupons can be combined
CREATE INDEX idx_cb_combination_list_a ON "os_cb_combination_list" ("coupon_batch_id_a");
CREATE INDEX idx_cb_combination_list_b ON "os_cb_combination_list" ("coupon_batch_id_b");

-- 7. PRODUCT/CATEGORY RESTRICTIONS
-- For fast restriction checking during validation
CREATE INDEX idx_cb_product_restriction_sku ON "os_cb_product_restiction_list" ("sku_id");
CREATE INDEX idx_cb_category_restriction_category ON "os_cb_category_restiction_list" ("category_id");

-- **AUDIT AND ADMINISTRATIVE INDEXES**
-- For reporting and administrative queries

-- 8. AUDIT TRACKING
-- For administrative queries on creation/modification
CREATE INDEX idx_coupon_batch_created_date ON "os_discount_coupon_batch" ("created_date");
CREATE INDEX idx_coupon_batch_created_by ON "os_discount_coupon_batch" ("created_by");
CREATE INDEX idx_discount_coupon_created_date ON "os_discount_coupon" ("created_date");
CREATE INDEX idx_coupon_redemption_created_date ON "os_coupon_redemption" ("created_date");

-- 9. COUPON TYPE AND STATUS QUERIES
-- For filtering by coupon characteristics
CREATE INDEX idx_coupon_batch_type_activated ON "os_discount_coupon_batch" ("coupon_type", "activated");
CREATE INDEX idx_coupon_batch_name ON "os_discount_coupon_batch" ("name") WHERE "name" IS NOT NULL;

-- **COMPOSITE INDEXES FOR COMPLEX QUERIES**
-- These support multi-column filtering scenarios

-- 10. ACTIVE COUPONS WITH TYPE
-- For finding specific types of active coupons
CREATE INDEX idx_coupon_batch_active_type_dates ON "os_discount_coupon_batch" ("activated", "coupon_type", "start_time", "end_time");
CREATE INDEX idx_coupon_batch_prefix_suffix ON "os_discount_coupon_batch" ("code_prefix", "code_suffix") WHERE "code_prefix" IS NOT NULL AND "code_suffix" IS NOT NULL;

-- 11. USER REDEMPTION WITH DATE RANGE
-- For user redemption history within date ranges
CREATE INDEX idx_redemption_user_date_order ON "os_coupon_redemption" ("user_id", "created_date", "order_id");

-- 12. CONDITION FILTERING
-- For complex condition-based coupon selection
CREATE INDEX idx_conditions_segment_price ON "os_coupon_batch_condition" ("customer_segment", "product_price");
-- CREATE INDEX idx_conditions_scope_restrictions ON "os_coupon_batch_condition" ("scope", "product_restriction", "category_restriction", "channel_restriction");

-- **REPORTING INDEXES**
-- For analytics and reporting queries

-- 13. REDEMPTION ANALYTICS
-- For coupon performance reporting
-- CREATE INDEX idx_redemption_batch_date ON "os_coupon_redemption" ("coupon_id", "created_date");
-- CREATE INDEX idx_redemption_date_batch ON "os_coupon_redemption" ("created_date", "coupon_id");

-- 14. USAGE PATTERNS
-- For analyzing coupon usage patterns
-- CREATE INDEX idx_coupon_usage_pattern ON "os_discount_coupon" ("coupon_batch_id", "redeem_count", "created_date");

-- **ENUM VALUE INDEXES**
-- For quick enum lookups and ordering
CREATE INDEX idx_coupon_batch_charset_enum_index ON "os_coupon_batch_charset_enum" ("index");
CREATE INDEX idx_coupon_type_enum_index ON "os_coupon_type_enum" ("index");
CREATE INDEX idx_cb_customer_segment_enum_index ON "os_cb_customer_segment_enum" ("index");
CREATE INDEX idx_cb_product_price_enum_index ON "os_cb_product_price_enum" ("index");
CREATE INDEX idx_cb_scope_enum_index ON "os_cb_scope_enum" ("index");
CREATE INDEX idx_cb_restriction_type_enum_index ON "os_cb_restriction_type_enum" ("index");
CREATE INDEX idx_cb_rule_enum_index ON "os_cb_rule_enum" ("index");
CREATE INDEX idx_cb_sales_channel_enum_index ON "os_cb_sales_channel_enum" ("index");


-- 1. os_coupon_batch_charset_enum
INSERT INTO "os_coupon_batch_charset_enum" ("value", "index", "charset") VALUES
('ALPHA', 1, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'),
('NUMERIC', 2, '0123456789'),
('ALPHANUMERIC', 3, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'),
('CUSTOM', 4, NULL);

-- 2. os_coupon_type_enum
INSERT INTO "os_coupon_type_enum" ("value", "index") VALUES
('PERCENTAGE', 1),
('ABSOLUTE_AMOUNT', 2);

-- 3. os_cb_customer_segment_enum
INSERT INTO "os_cb_customer_segment_enum" ("value", "index") VALUES
('NEW', 1),
('RETURNING', 2),
('ALL', 3);

-- 4. os_cb_restriction_type_enum
INSERT INTO "os_cb_restriction_type_enum" ("value", "index") VALUES
('BLACKLIST', 1),
('WHITELIST', 2),
('NA', 3);

-- 5. os_cb_product_price_enum
INSERT INTO "os_cb_product_price_enum" ("value", "index") VALUES
('REGULAR', 1),
('SALE', 2),
('ALL', 3);

-- 6. os_cb_sales_channel_enum
INSERT INTO "os_cb_sales_channel_enum" ("value", "index") VALUES
('ALL', 1),
('AT', 2),
('DE', 3);

-- 7. os_cb_scope_enum
INSERT INTO "os_cb_scope_enum" ("value", "index") VALUES
('CART', 1),
('SHIPPING', 2),
('CART_AND_SHIPPING', 3),
('SPECIFIC_PRODUCTS', 4);

-- 8. os_cb_rule_enum
INSERT INTO "os_cb_rule_enum" ("value", "index", "type", "value_type") VALUES
('CART_NO_OF_ITEMS', 1, 'CART', 'INTEGER'),
('CART_ORDER_VALUE', 2, 'CART', 'DECIMAL'),
('ITEM_PRICE', 3, 'ITEM', 'DECIMAL');

-- 9. os_cb_rule_op_enum
INSERT INTO "os_cb_rule_op_enum" ("value", "index", "rule_id", "list_value") VALUES
('LESS_THAN_EQUALS', 1, NULL, false),
('GREATER_THAN_EQUALS', 2, NULL, false);

