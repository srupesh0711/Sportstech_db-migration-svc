CREATE SEQUENCE os_sku_image_id_seq
  START WITH 1
  INCREMENT BY 1
  OWNED BY os_sku_image.id;

ALTER TABLE os_sku_image
ALTER COLUMN id SET DEFAULT nextval('os_sku_image_id_seq');

