CREATE SEQUENCE os_sub_cat_enabled_info_id_seq START 1;

ALTER TABLE os_sub_cat_enabled_info
ALTER COLUMN id SET DEFAULT nextval('os_sub_cat_enabled_info_id_seq');
