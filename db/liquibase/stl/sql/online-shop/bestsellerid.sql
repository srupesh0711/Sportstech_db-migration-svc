CREATE SEQUENCE os_bestseller_content_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER TABLE os_bestseller_content
ALTER COLUMN id SET DEFAULT nextval('os_bestseller_content_id_seq');
