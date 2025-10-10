CREATE SEQUENCE os_order_id_seq
  START WITH 1
  INCREMENT BY 1
  OWNED BY os_order.id;

ALTER TABLE os_order
ALTER COLUMN id SET DEFAULT nextval('os_order_id_seq');
