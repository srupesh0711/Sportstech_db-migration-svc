CREATE SEQUENCE os_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE os_category
ALTER COLUMN id SET DEFAULT nextval('os_category_id_seq');

