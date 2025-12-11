CREATE INDEX IF NOT EXISTS idx_os_user_lower_email_created_by
ON os_user (LOWER(email), created_by);
 
CREATE INDEX IF NOT EXISTS idx_os_user_lower_email
ON os_user (LOWER(email));
 
-- Index on user_id to speed up the join from os_user
CREATE INDEX IF NOT EXISTS idx_os_user_address_user_id
ON os_user_address (user_id);
 
-- Index on address_id to speed up the join to os_address
CREATE INDEX IF NOT EXISTS idx_os_user_address_address_id
ON os_user_address (address_id);
 
CREATE INDEX IF NOT EXISTS idx_os_order_order_number
ON os_order (order_number);
 
CREATE INDEX IF NOT EXISTS idx_os_order_item_order_id
ON os_order_item (order_id);
 
CREATE INDEX IF NOT EXISTS idx_uoi_signup_email_lower
ON user_onboarding_info (sign_up_type, LOWER(onboarded_email));
 
CREATE UNIQUE INDEX IF NOT EXISTS unique_plenty_variation_id ON os_sku (plenty_variation_id)
WHERE plenty_variation_id IS NOT NULL;
