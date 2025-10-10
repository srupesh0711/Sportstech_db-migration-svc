CREATE SEQUENCE unzer_webhook_id_seq START WITH 3001 INCREMENT BY 1;

ALTER TABLE unzer_webhooks ALTER COLUMN id SET DATA TYPE BIGINT;
ALTER TABLE unzer_webhooks ALTER COLUMN id SET DEFAULT nextval('unzer_webhook_id_seq');
