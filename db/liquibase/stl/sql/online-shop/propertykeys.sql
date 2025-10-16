--liquibase formatted sql

--changeset sportstech:fix_property_sequences_1
--comment: Link os_property_key.id column to os_property_key_id_seq sequence
ALTER TABLE os_property_key ALTER COLUMN id SET DEFAULT nextval('os_property_key_id_seq');

-- Sync the sequence to be higher than any existing IDs
SELECT setval('os_property_key_id_seq', COALESCE((SELECT MAX(id) FROM os_property_key), 0) + 1, false);

--rollback ALTER TABLE os_property_key ALTER COLUMN id DROP DEFAULT;

--changeset sportstech:fix_property_sequences_2
--comment: Link os_property_value.id column to os_property_value_id_seq sequence
ALTER TABLE os_property_value ALTER COLUMN id SET DEFAULT nextval('os_property_value_id_seq');

-- Sync the sequence to be higher than any existing IDs
SELECT setval('os_property_value_id_seq', COALESCE((SELECT MAX(id) FROM os_property_value), 0) + 1, false);

--rollback ALTER TABLE os_property_value ALTER COLUMN id DROP DEFAULT;

--changeset sportstech:fix_property_sequences_3
--comment: Link os_sku_property.id column to os_sku_property_id_seq sequence
ALTER TABLE os_sku_property ALTER COLUMN id SET DEFAULT nextval('os_sku_property_id_seq');

-- Sync the sequence to be higher than any existing IDs
SELECT setval('os_sku_property_id_seq', COALESCE((SELECT MAX(id) FROM os_sku_property), 0) + 1, false);

--rollback ALTER TABLE os_sku_property ALTER COLUMN id DROP DEFAULT;
