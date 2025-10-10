
CREATE SEQUENCE os_sub_category_id_seq START 1;

ALTER TABLE os_sub_category
ALTER COLUMN id SET DEFAULT nextval('os_sub_category_id_seq');
