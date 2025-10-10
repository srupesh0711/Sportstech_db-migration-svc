CREATE SEQUENCE os_category_image_id_seq START 1;

ALTER TABLE os_category_image
ALTER COLUMN id SET DEFAULT nextval('os_category_image_id_seq');
