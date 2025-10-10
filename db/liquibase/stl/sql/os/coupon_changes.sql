ALTER TABLE os_discount_coupon_batch ADD COLUMN max_redemption_per_customer int8;

ALTER TABLE os_discount_coupon_batch ADD COLUMN discount_percentage numeric(12,2);

ALTER TABLE os_cart ADD COLUMN discount_info TEXT;
