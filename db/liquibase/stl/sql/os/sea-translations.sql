-- Table Definition
CREATE TABLE "public"."os_sku_sea_title_tln" (
    "sku_id" int8,
    "translation_id" int8
);

-- Table Definition
CREATE TABLE "public"."os_sku_sea_desc_tln" (
    "sku_id" int8,
    "translation_id" int8
);

-- Add GTIN column to os_sku table
ALTER TABLE "public"."os_sku" ADD COLUMN "gtin" varchar(20);
