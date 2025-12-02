
ALTER TABLE "public"."unzer_payment_sessions" 
ADD COLUMN IF NOT EXISTS "invoice_id" VARCHAR(100);

ALTER TABLE "public"."unzer_payment_sessions" 
ADD COLUMN IF NOT EXISTS "payment_method_id" VARCHAR(100);

COMMENT ON COLUMN "public"."unzer_payment_sessions"."invoice_id" IS 'Invoice ID from Unzer charge/authorize response, used for ship notification';
COMMENT ON COLUMN "public"."unzer_payment_sessions"."payment_method_id" IS 'Payment method type ID (e.g., s-piv-xxx, s-crd-xxx) to determine if ship notification is required';
