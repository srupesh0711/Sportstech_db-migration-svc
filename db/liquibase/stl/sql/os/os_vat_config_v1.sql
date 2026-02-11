CREATE SEQUENCE IF NOT EXISTS os_vat_config_id_seq 
    START WITH (SELECT COALESCE(MAX(id), 0) + 1 FROM os_vat_config)
    OWNED BY os_vat_config.id;

ALTER TABLE os_vat_config 
    ALTER COLUMN id DROP DEFAULT,
    ALTER COLUMN id SET DATA TYPE BIGINT,
    ALTER COLUMN id SET NOT NULL,
    ALTER COLUMN id SET DEFAULT nextval('os_vat_config_id_seq');

SELECT setval('os_vat_config_id_seq', (SELECT MAX(id) FROM os_vat_config), true);

ALTER TABLE os_vat_config 
    ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY;