CREATE SEQUENCE IF NOT EXISTS os_listing_image_id_seq START 1;

ALTER TABLE os_listing_image
ALTER COLUMN id SET DEFAULT nextval('os_listing_image_id_seq');
