ALTER TABLE "public"."country" ADD CONSTRAINT IF NOT EXISTS uk_country_iso UNIQUE ("iso");

ALTER TABLE "public"."translation" ADD CONSTRAINT IF NOT EXISTS fk_translation_country FOREIGN KEY ("country") REFERENCES "public"."country" ("iso");




