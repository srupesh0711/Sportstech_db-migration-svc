CREATE SEQUENCE IF NOT EXISTS os_sku_enabled_info_id_seq START 1;

ALTER TABLE os_sku_enabled_info
ALTER COLUMN id SET DEFAULT nextval('os_sku_enabled_info_id_seq');
