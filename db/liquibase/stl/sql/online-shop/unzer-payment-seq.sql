CREATE SEQUENCE unzer_payment_sessions_seq START WITH 1 INCREMENT BY 1;

ALTER TABLE unzer_payment_sessions ALTER COLUMN id SET DEFAULT nextval('unzer_payment_sessions_seq');
