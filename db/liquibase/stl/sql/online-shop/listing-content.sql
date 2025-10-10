CREATE SEQUENCE IF NOT EXISTS os_listing_content_id_seq START 1;

ALTER TABLE os_listing_content
ALTER COLUMN id SET DEFAULT nextval('os_listing_content_id_seq');
