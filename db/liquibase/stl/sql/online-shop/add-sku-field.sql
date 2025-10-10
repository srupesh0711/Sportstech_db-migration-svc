
ALTER TABLE os_sku 
ADD COLUMN is_on_sale BOOLEAN DEFAULT false NOT NULL,
ADD COLUMN is_subscription_enabled BOOLEAN DEFAULT false NOT NULL;
