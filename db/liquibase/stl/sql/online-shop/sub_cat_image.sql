-- Create a new sequence (if one doesn't exist)
CREATE SEQUENCE os_sub_category_image_id_seq;

-- Attach the sequence to the 'id' column
ALTER TABLE os_sub_category_image
ALTER COLUMN id SET DEFAULT nextval('os_sub_category_image_id_seq');
