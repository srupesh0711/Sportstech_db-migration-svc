-- =====================================================
-- COUPON SYSTEM EXTERNAL FOREIGN KEY CONSTRAINTS
-- =====================================================
-- This file contains foreign key constraints that depend on external tables
-- Apply this migration AFTER the main coupon schema and dependent tables exist

-- =====================================================
-- TRANSLATION SYSTEM DEPENDENCIES
-- =====================================================
-- These constraints require the 'translation' table to exist

-- Charset enum translations
ALTER TABLE "os_cb_charset_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_coupon_batch_charset_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_charset_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;

-- Coupon type enum translations
ALTER TABLE "os_ct_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_coupon_type_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_ct_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;

-- Customer segment enum translations
ALTER TABLE "os_cb_cus_seg_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_cb_customer_segment_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_cus_seg_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;

-- Product price enum translations
ALTER TABLE "os_cb_prod_price_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_cb_product_price_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_prod_price_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;

-- Scope enum translations
ALTER TABLE "os_cb_scope_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_cb_scope_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_scope_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;

-- Restriction type enum translations
ALTER TABLE "os_cb_restriction_type_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_cb_restriction_type_enum" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_restriction_type_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;

-- Sales channel enum translations
ALTER TABLE "os_cb_sal_ch_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_sal_ch_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_cb_sales_channel_enum" ("id") ON DELETE CASCADE;

-- Rule enum translations
ALTER TABLE "os_cb_rule_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_rule_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_cb_rule_enum" ("id") ON DELETE CASCADE;

-- Rule operation enum translations
ALTER TABLE "os_cb_rule_op_name_tln" ADD FOREIGN KEY ("translation_id") REFERENCES "translation" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_rule_op_name_tln" ADD FOREIGN KEY ("enum_id") REFERENCES "os_cb_rule_op_enum" ("id") ON DELETE CASCADE;

-- =====================================================
-- USER SYSTEM DEPENDENCIES
-- =====================================================
-- This constraint requires the 'users' table to exist

ALTER TABLE "os_coupon_redemption" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE SET NULL;

-- =====================================================
-- PRODUCT SYSTEM DEPENDENCIES
-- =====================================================
-- These constraints require the 'os_sku' and 'os_category' tables to exist

ALTER TABLE "os_cb_product_restiction_list" ADD FOREIGN KEY ("sku_id") REFERENCES "os_sku" ("id") ON DELETE CASCADE;
ALTER TABLE "os_cb_category_restiction_list" ADD FOREIGN KEY ("category_id") REFERENCES "os_category" ("id") ON DELETE CASCADE;

-- =====================================================
-- CONSTRAINT VERIFICATION QUERIES
-- =====================================================
/*
-- Use these queries to verify that dependent tables exist before applying constraints:

-- Check if translation table exists
SELECT EXISTS (
    SELECT FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_name = 'translation'
);

-- Check if users table exists
SELECT EXISTS (
    SELECT FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_name = 'users'
);

-- Check if os_sku table exists
SELECT EXISTS (
    SELECT FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_name = 'os_sku'
);

-- Check if os_category table exists
SELECT EXISTS (
    SELECT FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_name = 'os_category'
);
*/
