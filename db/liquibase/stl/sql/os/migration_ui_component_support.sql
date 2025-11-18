
ALTER TABLE unzer_payment_sessions 
ALTER COLUMN paypage_id DROP NOT NULL;

COMMENT ON COLUMN unzer_payment_sessions.paypage_id IS 'Payment page ID from Unzer (only for HOSTED/EMBEDDED types, NULL for UI_COMPONENT)';
