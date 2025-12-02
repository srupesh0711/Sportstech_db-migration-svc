CREATE TABLE IF NOT EXISTS "public"."os_sku_affiliation_enabled_info" (
    "id" BIGSERIAL PRIMARY KEY,
    "sku_id" BIGINT,
    "country" VARCHAR(10),
    "enabled" BOOLEAN DEFAULT false,
    CONSTRAINT "fk_affiliation_enabled_sku" FOREIGN KEY ("sku_id") REFERENCES "public"."os_sku" ("id") ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS "idx_affiliation_enabled_sku_id" ON "public"."os_sku_affiliation_enabled_info" ("sku_id");

CREATE INDEX IF NOT EXISTS "idx_affiliation_enabled_country" ON "public"."os_sku_affiliation_enabled_info" ("country");

CREATE UNIQUE INDEX IF NOT EXISTS "idx_affiliation_enabled_sku_country_unique" ON "public"."os_sku_affiliation_enabled_info" ("sku_id", "country");
