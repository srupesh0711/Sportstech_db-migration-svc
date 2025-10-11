

--Added country to translation table

ALTER TABLE "public"."translation"
ADD COLUMN IF NOT EXISTS "country" varchar;
