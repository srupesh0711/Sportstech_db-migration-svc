-- 🔄 1. os_order_plenty_market_mapping
CREATE SEQUENCE IF NOT EXISTS os_order_plenty_market_mapping_id_seq
  START WITH 1
  INCREMENT BY 1
  OWNED BY os_order_plenty_market_mapping.id;

ALTER TABLE os_order_plenty_market_mapping
  ALTER COLUMN id SET DEFAULT nextval('os_order_plenty_market_mapping_id_seq');

SELECT setval(
  'os_order_plenty_market_mapping_id_seq',
  GREATEST((SELECT COALESCE(MAX(id), 0) FROM os_order_plenty_market_mapping), 1)
);


-- 🔄 2. os_order_item
CREATE SEQUENCE IF NOT EXISTS os_order_item_id_seq
  START WITH 1
  INCREMENT BY 1
  OWNED BY os_order_item.id;

ALTER TABLE os_order_item
  ALTER COLUMN id SET DEFAULT nextval('os_order_item_id_seq');

SELECT setval(
  'os_order_item_id_seq',
  GREATEST((SELECT COALESCE(MAX(id), 0) FROM os_order_item), 1)
);


-- 🔄 3. os_cart_items
CREATE SEQUENCE IF NOT EXISTS os_cart_items_id_seq
  START WITH 1
  INCREMENT BY 1
  OWNED BY os_cart_items.id;

ALTER TABLE os_cart_items
  ALTER COLUMN id SET DEFAULT nextval('os_cart_items_id_seq');

SELECT setval(
  'os_cart_items_id_seq',
  GREATEST((SELECT COALESCE(MAX(id), 0) FROM os_cart_items), 1)
);
