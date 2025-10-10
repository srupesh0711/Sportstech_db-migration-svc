CREATE SEQUENCE IF NOT EXISTS os_sku_shipping_option_id_seq START 1;
ALTER TABLE os_sku_shipping_option
ALTER COLUMN id SET DEFAULT nextval('os_sku_shipping_option_id_seq');
